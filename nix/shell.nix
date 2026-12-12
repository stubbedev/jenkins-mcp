{
  perSystem =
    { pkgs, self', ... }:
    {
      devShells.default = pkgs.mkShell {
        inputsFrom = [ self'.packages.default ];
        packages = [
          pkgs.just
          pkgs.nodejs_24
        ];
      };
    };
}
