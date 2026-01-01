From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 01 Jan 2026 17:49:09 +0000
Message-ID: <439258.c3703943422@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3703943422
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross-compiled registerised GHC also segfaults on ppc64le?

Yes, in fact `ghc-pkg recache` also segfaults, so the derivation for the binary compiler itself fails.

> Might make sense to just cross-compile it unregisterised by default for 64-bit POWER then.

Yes, that's a good idea. I'd maybe like to characterize the issue a bit better when submitting a PR, but I'm cross-compiling from aarch64, so it takes several hours to build GHC, and so I haven't spent time on building things I know are broken.

I have been successful with the GHC 9.4.8 on nixos-25.11 cross bootstrap. Here's the build machine side:

```
ghc948 = compiler.ghc948.override {
  enableDocs = false;
  enableNativeBignum = true;
  enableNuma = false;
  enableProfiledLibs = false;
  enableShared = false;
  enableUnregisterised = true;
  libffi = null;
  stdenv = self.makeStaticBinaries self.stdenv; # this is the new part
}
```

And here's the target machine side: https://github.com/smaeul/nixpkgs/commits/386472554a34ca5d14ad341c50f82fd3f9205868

The tarball's only library dependency is `pkgsMusl.libiconv`, which could probably be copied into the tarball, and then you could probably use `${pkgs.musl.dev}/bin/musl-gcc` on the target instead of requiring a musl-targeting toolchain (`pkgsMusl.stdenv`).

My plan is:
1) Integrate `nukeReferences` so the build script can work with multiple tarballs
2) Build a big-endian tarball, which should cover both glibc and musl `hostPlatform`
3) Open a pull request
4) Try to figure out how to automate building of trusted tarballs (like `make-bootstrap-tools-cross.nix`)
