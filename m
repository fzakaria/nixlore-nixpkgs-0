From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sun, 28 Dec 2025 23:02:40 +0000
Message-ID: <439258.c3695118416@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3695118416
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Please let me know if there's a better place to discuss this.)

>> I still need to give a static build a try, but doing bootstrapping via cross-compiled & tarball'd static GHC builds might be doable after all. Though I should prolly not be the person that figures out all the details of that ^^_"_.
>
> I started working on this, but got a little stuck in terms of which direction to go and also don't have a ton of time at the moment, but hopefully I'll figure all of that out eventually.

I am also interested in getting cross bootstrapping working and merged. My system is using musl as system libc (`nixpkgs.hostPlatform = "powerpc64le-linux-musl"`), so the Debian binary package will not work easily. I was able to successfully bootstrap a native GHC from `aarch64-linux-musl` on nixos-25.05 with the following steps:

1. Cross-compile an unregisterised GHC 9.2.1 (to avoid https://gitlab.haskell.org/ghc/ghc/-/issues/21914) with the following overlay:

```
ghc921 = let
  flake = config.nix.registry.nixpkgs.flake;
  pkgFunc = import "${flake}/pkgs/development/compilers/ghc/common-make-native-bignum.nix" {
    version = "9.2.1";
    sha256 = "sha256-9EQBL5ehNtmUD3fN/wP9pI+UdeLtD+yWbE01xN9V90Y=";
  };
in (self.callPackage pkgFunc {
  bootPkgs = self.pkgsBuildBuild.haskell.packages.ghc8107Binary;
  buildTargetLlvmPackages = self.pkgsBuildTarget.llvmPackages_12;
  llvmPackages = self.llvmPackages_12;
  python3 = self.buildPackages.python311;
  inherit (self.buildPackages.python311Packages) sphinx;
  inherit (self.buildPackages.darwin) autoSignDarwinBinariesHook xattr;

  enableDocs = false;
  enableNativeBignum = true;
  enableShared = false;
  enableUnregisterised = true;
  libffi = null;
}).overrideAttrs (prev: {
  # One patch doesn't apply to GHC 9.2.1
  patches = lib.filter (patch: ! lib.hasInfix "fcompact-unwind" patch) prev.patches;

  # Required for glibc->musl cross, fixed already in nixos-25.11
  preConfigure = prev.preConfigure + ''
    export LOCALE_ARCHIVE="${self.buildPackages.glibcLocales}/lib/locale/locale-archive"
  '';
});
```

2. Create a tarball from that store path and make it available to the powerpc64le system. The binaries in this tarball only link to `musl` and `libiconv`. I didn't try to force static linking because the destination system already had the musl dynamic linker available. I could try making the bootstrap binaries fully static, but maybe this isn't necessary since musl is only a small dependency?
3. Replace GHC 9.2.8 in the bootstrap chain with the binary distribution:

```
ghc928 = self.stdenv.mkDerivation rec {
  dontBuild = true;

  installPhase = ''
    lib=$out/lib/ghc-${version}
    mkdir $out
    cp -a * $out
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      $lib/bin/*
    substituteInPlace \
      $out/bin/{{ghc,ghc-pkg,ghci,runghc}-${version},hp2ps,hpc,hsc2hs} \
      --replace-fail /nix/store/6jpk1jfwk9q34rkbrqgsm51q6qrk2y25-bash-interactive-powerpc64le-unknown-linux-musl-5.2p37 ${self.bash}
    substituteInPlace \
      $out/bin/{{ghc,ghc-pkg,ghci,runghc}-${version},hp2ps,hpc,hsc2hs} \
      $lib/package.conf.d/*.conf \
      --replace-fail /nix/store/y3lyzyix0k5z261x3f037bp4hv3wvnfv-ghc-musl-native-bignum-powerpc64le-unknown-linux-musl-9.2.1 $out
    substituteInPlace \
      $lib/package.conf.d/base-*.conf \
      $out/nix-support/propagated-target-target-deps \
      --replace-fail /nix/store/2ziimb6c5bl6nxvvdnv98mvr9xmdg4g1-musl-iconv-1.2.5 ${self.libiconv}
    substituteInPlace \
      $lib/settings \
      --replace-fail /nix/store/fr65r5hmph1ppwsfmrcy2avpm0f3nzif-gcc-wrapper-14.3.0 ${self.stdenv.cc} \
      --replace-fail /nix/store/dvcs0j71x7rrsv22p4xjn2avyjyiymdl-binutils-wrapper-2.44 ${self.stdenv.cc.bintools}
    rm $lib/package.conf.d/package.cache
    $out/bin/ghc-pkg recache --global
  '';

  meta.license = lib.licenses.bsd3;

  passthru = {
    enableShared = false;
    haskellCompilerName = "ghc-${version}";
    targetPrefix = "";
  };

  pname = "ghc-binary-cross";
  sourceRoot = ".";

  src = self.fetchurl {
    hash = "sha256-XgDmtoWXPRPT5u717oSEqMep3VjbVyWYcff2DlIAYEY=";
    url = "https://distfiles.smaeul.xyz/nix/ghc-musl-native-bignum-powerpc64le-unknown-linux-musl-${version}.tar.xz";
  };

  version = "9.2.1";
};
```

4. Allow hadrian to build with an unregisterised GHC:

```
ghc963 = compiler.ghc963.override (prev: {
  hadrian = compiler.ghc963.passthru.hadrian.overrideAttrs (prev: {
    configureFlags = prev.configureFlags ++ [ "-f-threaded" ];
  });
});
```

I did not have any issues with failing tests. I plan to try to reproduce this on nixpkgs master, wight GHC 9.4.8 as the cross-compiled bootstrap version.
