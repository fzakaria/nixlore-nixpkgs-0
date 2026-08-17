From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Mon, 17 Aug 2026 03:27:23 +0000
Message-ID: <428871.rc3793631674@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774288899@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774288899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3793631674
X-GitHub-Login: greg-hellings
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

I'm not sure what you're angling towards here.

Prior to lld v16 its default was `--undefined-version`. After that point they set the default to `--no-undefined-version`, flipping the default behavior. This resulted in mass issues with building packages across lots of systems because developers had frequently been ignoring the issues it could bring such as undefined symbols.

The linked bug below filed by one of Nix's own maintainers upstream to zlib documented that failure and claims that the package was now broken on Linux, GNU, Solaris, and BSD systems.  The overall guidance from upstream (meaning LLVM/lld) when changing their defaults was that packages and systems that required the old behavior should add `--undefined-version` to revert to the older behavior until they could fix the package to compile without it.

Nothing is being disabled for Windows. In fact, leaving Windows out of this flag makes Windows behavior MORE strict, as the `--no-undefined-version` is the stricter lint check during link time. The guard here should be as narrow as possible and only apply to those systems where the flag is strictly necessary. Windows isn't one of them. And I don't have access to the other systems listed in the upstream bug to check if it is still an issue there.

It seems that you're pushing to enable the more lax behavior on Windows, when that's not really desirable. The fix should be narrowly limited as it enables behavior in the linker that is more risky to the resulting binary's stability and correctness. Since zlib builds just fine on Windows without the more lax argument, then there is no reason it should be relaxed with this argument. And the linked bug already documents the issue in `lld`/`zlib` on the affected systems. The goal is to some day eliminate this block entirely. Not to expand it to cover other systems it doesn't need.
