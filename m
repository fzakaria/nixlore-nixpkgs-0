From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Tue, 30 Jun 2026 14:43:37 +0000
Message-ID: <536489.rc3499619247@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3493299205@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3493299205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3499619247
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-openscad-package/default.nix b/pkgs/build-support/build-openscad-package/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +          for target in ${lib.escapeShellArgs installTargets}; do
> +            # Support globs by letting Bash evaluate them if the target exists
> +            if [ -e $target ]; then
> +              cp -r $target "$targetDir/"
> +            else
> +              echo "Warning: target $target not found."
> +            fi
> +          done

After fighting with bash for almost two hours, I have decided to not support globs in the installTargets and rather only support literal filepaths, if a usecase for globs ever appears, well, we will leverage on the power of nix for that.

This is the shell I used to test:

```nix
let
  pkgs = import ./default.nix {
    overlays = [
      (final: prev: {
        openscadPackages = prev.openscadPackages.overrideScope (
          openscadFinal: openscadPrev: {
            dummylib = dummylib;
          }
        );
      })
    ];
  };

  dummySrc = pkgs.runCommand "mock-chaotic-repo" { } ''
    mkdir -p $out/modules \
                 $out/unwanted-clutter \
                 $out/utils \
                 $out/"folder with spaces" \
                 $out/empty-dir \
                 $out/glob-char-\* \
                 $out/dot-files

        echo "module main_core() { sphere(10); }" > $out/core.scad
        echo "module main_utils() { cube(5); }" > $out/utils.scad
        echo "module nested_mod() { cylinder(10); }" > $out/modules/shapes.scad
        echo "module math_helpers() { square(2); }" > $out/utils/math.scad

        echo "module spaced() { circle(1); }" > $out/"my file.scad"

        echo "module weird() { echo; }" > $out/glob-char-\*/actual.scad

        echo "secret config" > $out/modules/.hidden-config

        echo "print('broken script')" > $out/unwanted-clutter/dont_copy_me.py
        echo "unwanted markdown" > $out/README.md
  '';

  dummylib = pkgs.buildOpenSCADPackage {
    pname = "dummylib";
    version = "1.0.0";
    libName = "dummylib";
    src = dummySrc;

    installTargets = [
      # Standard assertions
      "core.scad"
      "modules"

      # Spaces in filenames
      "my file.scad"

      #Literal Glob character in the actual target string
      "glob-char-*"
    ];
  };

in
pkgs.mkShell {
  name = "openscad-installTargets-test";

  buildInputs = [
    (pkgs.openscad.withPackages (ps: [ ps.dummylib ]))
  ];

  shellHook = ''
    local targetPath="${pkgs.openscadPackages.dummylib}/share/openscad/libraries/dummylib"
    ls -R "$targetPath"
  '';
}
```
