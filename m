From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-7.3-modules
Date: Mon, 09 Nov 2026 08:32:11 +0000
Message-ID: <578000.c6735657312@nixpkgs.nixlore.dev>
In-Reply-To: <578000@nixpkgs.nixlore.dev>
References: <578000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578000#issuecomment-6735657312
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation shown below works for me[^1] on unstable with Linux 6.18.
[^1]: In the sense that it builds and I get signed kernel modules, I have not tried integrating it into my kernel.

I had to remove your override of `iptables`, I presume that you are using a modified version.

Your package above has an odd output with `lib` and `nix/store` in `$out` because of the way variables are being configured.

The upstream package does this in the install phase: `install -dm0755 "${DESTDIR}/${xtlibdir}";`. In your package above you set `DESTDIR` and `libdir`, but do not specify `xtlibdir` so it is set to the location of `xtable` itself and you get a doubly nested output, namely `/nix/store/rbcbllqrcldpgp876v1mgjsxljvmacw6-xtables-addons-3.31/nix/store/rbcbllqrcldpgp876v1mgjsxljvmacw6-xtables-addons-3.31/`. I have added more `configureFlags` to get a more typical `$out` layout.

Because we are building a user space library and kernel modules, I have had to manually write the build and install phases so that `kernelModuleMakeFlags` does not leak into the build of the the user space library. Else linking fails. I am not aware of a way to do this using the helpers in a single derivation.

It is important to add `kernelModuleMakeFlags` because it provides the signing package, amongst other things.

The reason that you will have gotten an error saying "no rule to target `modules_install`"  is because it is nested in the extensions directory.

 Derivation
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
  kernelModuleMakeFlags ? null,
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
    iptables
  ];

  hardeningDisable = lib.optionals (kernel != null) [
    "pic"
    "format"
  ];

  env = {
    DESTDIR = placeholder "out";
  };

  configureFlags = [
    "--libdir=/lib"
    "--with-xtlibdir=/lib/xtables"
    "--sbindir=/sbin"
    "--mandir=/share/man"
  ]
  ++ lib.optionals (kernel == null) [
    "--without-kbuild"
  ]
  ++ (lib.optionals (kernel != null) [
    "--with-kbuild=${kernel_build_directory}"
  ]);

  # We use manually defined build and install phases, because if we use
  # makeFlags the kernelModuleMakeFlags will leak into the user-space library
  # build overriding things.
  dontUseMakeBuild = true;
  dontUseMakeInstall = true;

  buildPhase = ''
    runHook preBuild

    # Build kernel extension modules
    ${lib.optionalString (kernel != null) ''
      make -C extensions \
        ${lib.escapeShellArgs kernelModuleMakeFlags} \
        KERNELRELEASE=${kernel.modDirVersion} \
        KERNEL_DIR=${kernel_build_directory} \
        modules
    ''}

    # Build userspace extensions
    make -C extensions \
      user-all-local

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    # Install kernel extension modules
    ${lib.optionalString (kernel != null) ''
      # Install kernel modules
      make -C extensions \
        ${lib.escapeShellArgs kernelModuleMakeFlags} \
        KERNELRELEASE=${kernel.modDirVersion} \
        KERNEL_DIR=${kernel_build_directory} \
        DESTDIR="$DESTDIR" \
        modules_install
    ''}

    # Install userspace extensions
    make -C extensions \
      DESTDIR="$DESTDIR" \
      user-install-local

    runHook postInstall
  '';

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
