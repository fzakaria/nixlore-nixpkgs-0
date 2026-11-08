From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-7.3-modules
Date: Sun, 08 Nov 2026 19:35:59 +0000
Message-ID: <578000.c6726122988@nixpkgs.nixlore.dev>
In-Reply-To: <578000@nixpkgs.nixlore.dev>
References: <578000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578000#issuecomment-6726122988
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You will have to update the packaging of `xtables-addons`; see [#575192](https://github.com/NixOS/nixpkgs/issues/575192).

I must be missing something, because attempting to adopt changes from various packages leads to errors like;

```
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash KERNELRELEASE=7.3.0 KERNEL_DIR=/nix/store/b8bcbkmbiiwlpzqmsk96plmc4q5bgx7a-linux-7.3-dev/lib/modules/7.3.0/build INSTALL_MOD_PATH=\$\(out\) xtlibdir=lib/xtables INSTALL_MOD_PATH=\$\(out\) INSTALL_MOD_DIR=extra INSTALL_MOD_STRIP=1 DEPMOD=true modules_install
       > make: *** No rule to make target 'modules_install'.  Stop.
```

Here's the current changes to the `package.nix` file that I've not yet force pushed to the PR because they don't seem to function correctly;

```nix
{
  lib,
  stdenv,
  pkg-config,
  fetchFromCodeberg,
  coreutils,
  gnumake,
  zstd,
  autoreconfHook,
  iptables,
  kernel ? null,
  ...
}:
let
  kernel_build_directory = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
in
stdenv.mkDerivation (finalAttrs: {
  pname = "xtables-addons";
  version = "3.31";

  __structuredAttrs = true;

  strictDeps = true;

  src = fetchFromCodeberg {
    owner = "jengelh";
    repo = finalAttrs.pname;
    rev = "v${finalAttrs.version}";
    hash = "sha256-jjcpiSwTL3wvDFzaUpaCsA543c+eloQ9KVgWJE0sEv8=";
  };

  nativeBuildInputs = [
    coreutils
    gnumake
    zstd
    autoreconfHook
    pkg-config
  ]
  ++ lib.optionals (kernel != null) kernel.moduleBuildDependencies;

  buildInputs = [
    ## Prevent infinite recursion
    (iptables.override { xtablesAddons = false; })
  ];

  hardeningDisable = lib.optionals (kernel != null) [
    "pic"
    "format"
  ];

  env = {
    DESTDIR = placeholder "out";
  };

  configureFlags = [
    ## NOTE: it would be cool to re-use `DESTDIR` but Makefiles do not like it
    # "--libdir=$DESTDIR/lib"
    "--libdir=${placeholder "out"}/lib"
  ]
  ++ lib.optionals (kernel == null) [
    "--without-kbuild"
  ]
  ++ (lib.optionals (kernel != null) [
    "--with-kbuild=${kernel_build_directory}"
  ]);

  makeFlags = lib.optionals (kernel != null) [
    "KERNELRELEASE=${kernel.modDirVersion}"
    "KERNEL_DIR=${kernel_build_directory}"
    "INSTALL_MOD_PATH=$(out)"
  ];

  installTargets = lib.optionals (kernel != null) [
    "modules_install"
  ];

  installFlags = [
    "xtlibdir=lib/xtables"
  ] ++ (lib.optionals (kernel != null) [
    "INSTALL_MOD_PATH=$(out)"
    "INSTALL_MOD_DIR=extra"
    "INSTALL_MOD_STRIP=1"
    "DEPMOD=true"
  ]);

  meta = {
    description = "Xtables-addons is a set of extensions that were not accepted in the Linux kernel and/or main Xtables/iptables package";
    homepage = "https://inai.de/projects/xtables-addons/";
    changelog = "https://codeberg.org/jengelh/xtables-addons/src/tag/v${finalAttrs.version}";
    platforms = iptables.meta.platforms;
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ S0AndS0 ];
  };
})
```
