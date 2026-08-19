From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Wed, 19 Aug 2026 14:54:37 +0000
Message-ID: <428871.rc3814101343@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774288899@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774288899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3814101343
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
>          [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
>        );
>      }
> -    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld") {
> +    // lib.optionalAttrs (stdenv.hostPlatform.linker == "lld" && !stdenv.hostPlatform.isWindows) {

You are right, and sorry for pushing that direction too hard - this is certainly not your responsibility. I just don't like the idea of us dragging and complicating more dead code that we are not sure we need. I checked the following packages:

```
pkgsCross.x86_64-{freebsd,openbsd}.zlib
```

And they all build fine without `NIX_LDFLAGS = "--undefined-version"`, when that change is applied upon branch `master`. I verified that the `NIX_LDFLAGS` removal actually changes the derivation paths to prove that this removal is meaningful for these platforms. Also the `x86_64-netbsd-llvm` platform seems to have `hostPlatform.linker = "lld"`, but the `pkgsCross.x86_64-netbsd-llvm.zlib` fails to build long before it reaches building `stdenv`.

Hence, if we won't get a reply from @alyssais and/or @rhelmot regarding whether they can still reproduce the issue reported upstream at https://github.com/madler/zlib/issues/960 , I think we should be safe to remove this dead code. Until then, I updated the PR to remove it in a separate, prior commit, and we should be able to merge this PR as is unless we get a negative reply from them.

Let's wait for ~2 weeks since they are experienced Nixpkgs contributors and this package is a critical component in Nixpkgs.
