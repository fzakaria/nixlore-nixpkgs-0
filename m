From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjpeg: Fix CMake variables about CMake module install location and improve overridability with `finalAttrs`
Date: Wed, 05 Nov 2025 08:14:40 +0000
Message-ID: <428932.c3489869926@nixpkgs.nixlore.dev>
In-Reply-To: <428932@nixpkgs.nixlore.dev>
References: <428932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428932#issuecomment-3489869926
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among the direct dependencies, `poppler`, `gdal`, and `opencv4` seems to have the most dependent packages.

I short-cut the build with the following commands, and all three packages build successfully.
- `poppler` and `gdal`:
  ```sh
  nix build --no-link --print-out-paths -L --impure --expr "
    let
      pkgsBase = import $(nix eval --raw .?ref=origin/master#path) { };
      pkgsChanged = import ./. { };
      poppler = pkgsBase.callPackage pkgsBase.poppler.override { inherit (pkgsChanged) openjpeg; };
      gdal = pkgsBase.callPackage pkgsBase.gdal.override { inherit (pkgsChanged) openjpeg; inherit poppler; };
    in
    gdal.tests
  "
  ```
- `opencv4`:
  ```sh
  nix build --no-link --print-out-paths -L --impure --expr "
    let
      pkgsBase = import $(nix eval --raw .?ref=origin/master#path) { };
      pkgsChanged = import ./. { };
      inherit (pkgsBase) lib;
      opencv4 = pkgsBase.callPackage pkgsBase.opencv4.override {
        inherit (pkgsChanged) openjpeg;
        inherit opencv4;
      };
      python3Packages' = (pkgsBase.python3.override {
        packageOverrides =
          final: prev: {
            opencv4 = final.toPythonModule (opencv4.override {
              enablePython = true;
              pythonPackages = final;
            });
          };
      }).pkgs;
    in
    opencv4.tests
    // {
      gst-plugins-bad = opencv4.tests.gst-plugins-bad.override {
        opencv4-tests = { }; # See issue #458673
        opencvSupport = true;
        inherit opencv4;
      };
      pythonEnabled = python3Packages'.opencv4;
    }
  "
  ```
