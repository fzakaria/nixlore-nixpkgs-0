From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: Add the ability to cross-compile a stage3 bindist
Date: Tue, 08 Dec 2026 12:38:47 +0000
Message-ID: <597366.c7517185362@nixpkgs.nixlore.dev>
In-Reply-To: <597366@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366#issuecomment-7517185362
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that `enableStage3` is only used to make a tarball, it is actually easier to do that part in the GHC derivation rather than separately, so `fixupStage` cannot touch any of the files. Running `patchelf` on the binaries too many times in a row breaks them. I pushed what I implemented and am using locally. Here is how I am using it on the source machine (`aarch64-linux`):

```nix
ghc-cross = final.pkgsCross.musl-power.buildPackages.haskell.compiler.ghcHEAD.override {
  enableDocs = false;
  enableNativeBignum = true;
  enableNuma = false;
  enableProfiledLibs = false;
  enableStage3 = true;
  enableTerminfo = false;
};
```

And here's the target machine (`powerpc64le-linux-musl`):

```nix
ghc-bootstrap = final.stdenv.mkDerivation (finalAttrs: let
  inherit (final) bashNonInteractive libffi stdenv zstd;

  libPath = lib.makeLibraryPath [ libffi ];
in {
  __structuredAttrs = true;

  allowedReferences = [
    "out"
    bashNonInteractive
    libffi
    libffi.dev
    stdenv.cc.cc.lib
    stdenv.cc.libc
  ];

  dontBuild = true;

  meta = prev.haskell.compiler.ghcHEAD.meta // {
    license = lib.licenses.bsd3;
  };

  nativeBuildInputs = [ zstd ];
  passthru = prev.haskell.compiler.ghcHEAD.passthru;
  pname = "ghc-bootstrap";

  prePatch = ''
    libdir=$(echo lib/*ghc-${finalAttrs.version})
    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath '$ORIGIN'/../$libdir:${libPath} bin/*-${finalAttrs.version}
    patchShebangs --build mk/*.sh
    substituteInPlace lib/package.conf.d/{ghci,rts}-*.conf \
      --replace-fail /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-${stdenv.hostPlatform.config}-3.8.0-dev ${libffi.dev}
    substituteInPlace lib/package.conf.d/{ghci,rts}-*.conf \
      --replace-fail /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-${stdenv.hostPlatform.config}-3.8.0 ${libffi}
  '';

  src = fetchurl {
    hash = "sha256-nb9jZPFAojRqTReYoo9UACMUPd4QYXckp/wUho1ov80=";
    url = "https://distfiles.smaeul.xyz/nix/ghc-${finalAttrs.version}-${stdenv.hostPlatform.config}.tar.zst";
  };

  strictDeps = true;
  stripDebugFlags = [ "-S" "--keep-file-symbols" ];
  version = "10.1.20261114";
});
```

So far the only build/test failures I have seen on the target are due to the GHC version being too new, which is expected.
