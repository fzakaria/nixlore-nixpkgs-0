From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: move environment variables into env for structuredAttrs
Date: Sun, 15 Feb 2026 11:00:24 +0000
Message-ID: <489960.c3904218972@nixpkgs.nixlore.dev>
In-Reply-To: <489960@nixpkgs.nixlore.dev>
References: <489960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3904218972
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess it needs to eval at least the keys of `env` if it wants to determine if it already contains `NIX_CFLAGS_LINK`, while `env` depends on `finalAttrs`?

Using `optionalAttrs` + `finalAttrs` for parts of `env` is almost unique here, but now I wonder if the other instances have similar issues:
```
$ git grep optionalAttrs.finalAttrs
pkgs/by-name/ar/arrow-cpp/package.nix:    // lib.optionalAttrs finalAttrs.doInstallCheck {
pkgs/by-name/un/unified-memory-framework/package.nix:  env = lib.optionalAttrs finalAttrs.doCheck {
pkgs/development/compilers/dotnet/wrapper.nix:          // lib.optionalAttrs finalAttrs.finalPackage.hasILCompiler {
pkgs/development/cuda-modules/packages/tests/cmake/package.nix:        cmakeListsReplacements = optionalAttrs finalAttrs.requireCxxStandard14 {
```

and it seems so:
```
$ nix-build -A pkgsStatic.unified-memory-framework
[...]
error: infinite recursion encountered
```

If I set `__structuredAttrs = true;` on that derivation that changes it into a different, unrelated issue. However, I thought that `finalAttrs.doCheck` is an anti-pattern and that it should be `finalAttrs.finalPackage.doCheck` instead and then the infinite recursion comes back.

And then circling back to this package: should `finalAttrs.doInstallCheck` also be `finalAttrs.finalPackage.doInstallCheck`?
