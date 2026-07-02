From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 19:33:42 +0000
Message-ID: <536489.rc3515651763@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511222798@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511222798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3515651763
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
> @@ -0,0 +1,13 @@
> [...]
> +}:
> +
> +lib.makeScope newScope (
> +  self:
> +  lib.recurseIntoAttrs {
> +    inherit openscad buildOpenSCADPackage;
> +  }
> +)

You're right, I just checked in the REPL. 

Forgive me if there's something I'm not seeing, but doesn't this shell working (and actually seeing the dummyllib's files) prove that `openscadPackagesExtended.openscad` does indeed use the extended scope? 

```nix
let
  pkgs = import ./default.nix {
    overlays = [
      (final: prev: {
        openscadPackages = prev.openscadPackages.overrideScope (
          openscadFinal: openscadPrev: {
            inherit dummylib;
          }
        );
      })
    ];
  };
  lib = pkgs.lib;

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

  installTargets = [
    # Standard assertions
    "core.scad"
    "modules"

    # Spaces in filenames
    "my file.scad"

    #Literal Glob character in the actual target string
    "glob-char-*"
  ];
  dummylib = pkgs.buildOpenSCADPackage {
    pname = "dummylib";
    version = "1.0.0";
    libName = "dummylib";
    src = dummySrc;
    inherit installTargets;
  };

in
pkgs.mkShell {
  name = "openscad-installTargets-test";

  buildInputs = [
    (pkgs.openscadPackages.openscad.withPackages (ps: [ ps.dummylib ]))
  ];

  shellHook = ''
    echo "Expected files: ${lib.toString installTargets}"
    local targetPath="${pkgs.openscadPackages.dummylib}/share/openscad/libraries/dummylib"
    ls -R "$targetPath"
  '';
}
```

It is the same shell as the last time I shared it except I changed the `buildInputs`' openscad package from `pkgs.openscad` to `pkgs.openscadPackages.openscad`. In my understanding, the `openscadPackages` used by `withPackages` was extended using `overrideScope`, so that means `withPackages` did see the new set.

That said, I checked out `pkgs/top-level/lean-packages.nix` and it looks like this:
```nix
{
  lib,
  newScope,
}:

lib.makeScope newScope (self: {
  lean4 = self.callPackage ../development/lean-modules/lean4 { };

  buildLakePackage = self.callPackage ../build-support/lake { };

   # actual package definitions...
})

``` 
Which looks very similar to what you suggested, so there clearly must be a reason why it is that way, but I can't seem to find it. 

I clearly need a lesson or two on creating new package sets, do you know of a resource where I could learn more so I'm not bothering you with these mistakes? (other than reading source code)
