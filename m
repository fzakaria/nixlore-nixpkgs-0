From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] rPackages: fix more dependencies when using strictDeps
Date: Fri, 10 Jul 2026 20:12:52 +0000
Message-ID: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting https://github.com/NixOS/nixpkgs/pull/539315

This takes care of almost all packages that have any overrides.

Changing the last line of `r-modules/default.nix` to the following:
```nix
self
// {
  _debug = lib.filter (pkg: pkg != null) (
    lib.map
      (
        name:
        if
          lib.elem name [
            "redatamx" # "Andromeda" tries to download data?
            "bigGP" # $out/library/Rmpi/libs/Rmpi.so: undefined symbol: mpi_universe_size
            "arrow"
            "prqlr" # $out/library/00LOCK-prqlr/00new/prqlr/libs/prqlr.so: cannot enable executable stack as shared object requires: Invalid argument
            "cn_farms" # sparse_farms.c:111:31: error: implicit declaration of function 'R_R_Calloc'; did you mean 'R_Calloc'?

            "ROracle" # unfree

            # long builds:
            "opencv"
            "FlexReg"
            "networkscaleup"

            # needs to be fixed:
            "iscream" # Rhtslib patch for strictDeps?
          ]
          || (self.${name}.meta.broken or false)
        then
          null
        else
          self.${name}
      )
      (
        lib.attrNames packagesWithNativeBuildInputs
        ++ lib.attrNames packagesWithBuildInputs
        ++ lib.attrNames (otherOverrides self self)
      )
  );
}
```
and then running `nix-build -A rPackages._debug` (maybe with `--max-jobs 1`) I was able to build everything listed inside `packagesWithNativeBuildInputs`, `packagesWithBuildInputs` and `otherOverrides`, except the packages listed in the ignorelist.

I did this both with and without my strictDeps patch.

Btw this is my strictDeps version of `generic-builder.nix`
```nix
{
  stdenv,
  lib,
  R,
  xvfb-run,
  util-linux,
  gettext,
  gfortran,
  libiconv,
}:

args:

stdenv.mkDerivation (
  {
    name = "r-${args.name or "${args.pname}-${args.version}"}";

    strictDeps = true;

    nativeBuildInputs =
      (args.nativeBuildInputs or [ ])
      ++ [
        R
        gettext
      ]
      ++ lib.optionals (args.requireX or false) [
        util-linux
        xvfb-run
      ]
      ++ lib.optionals stdenv.hostPlatform.isDarwin [
        gfortran
      ];

    buildInputs =
      (args.buildInputs or [ ])
      ++ [
        R
        gettext
      ]
      ++ lib.optionals stdenv.hostPlatform.isDarwin [
        gfortran
        libiconv
      ];

    enableParallelBuilding = true;

    env = (args.env or { }) // {
      NIX_CFLAGS_COMPILE =
        (args.env.NIX_CFLAGS_COMPILE or "")
        + lib.optionalString stdenv.hostPlatform.isDarwin " -I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
    };

    configurePhase = ''
      runHook preConfigure

      export MAKEFLAGS+="''${enableParallelBuilding:+-j$NIX_BUILD_CORES}"
      export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"

      if [ -f ./configure ] && [ -z "''${dontPatchShebangsInConfigure:-}" ]; then
        patchShebangs --build ./configure
      fi

      runHook postConfigure
    '';

    buildPhase = ''
      runHook preBuild
      runHook postBuild
    '';

    installFlags =
      (args.installFlags or [ ]) ++ (if (args.doCheck or true) then [ ] else [ "--no-test-load" ]);

    rCommand =
      if (args.requireX or false) then
        # Unfortunately, xvfb-run has a race condition even with -a option, so that
        # we acquire a lock explicitly.
        "flock ${xvfb-run} xvfb-run -a -e xvfb-error R"
      else
        "R";

    checkPhase = ''
      # noop since R CMD INSTALL tests packages
    '';

    installPhase = ''
      runHook preInstall
      mkdir -p $out/library
      $rCommand CMD INSTALL --built-timestamp='1970-01-01 00:00:00 UTC' $installFlags --configure-args="$configureFlags" -l $out/library .
      runHook postInstall
    '';

    postFixup = ''
      if test -e $out/nix-support/propagated-build-inputs; then
        ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
      fi
    ''
    + (args.postFixup or "");
  }
  // (lib.removeAttrs args [
    "name"
    "nativeBuildInputs"
    "buildInputs"
    "env"
    "installFlags"
    "postFixup"
  ])
)
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540492
base-commit: 27e0cb488a71e505e65567d30e24d982e44012b2
