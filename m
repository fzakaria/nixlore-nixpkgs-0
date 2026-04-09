From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: force C standard to gnu17 for all compilers
Date: Thu, 09 Apr 2026 22:02:45 +0000
Message-ID: <508298.rc3060902540@nixpkgs.nixlore.dev>
In-Reply-To: <508298.patch.f91d7d8520a5@nixpkgs.nixlore.dev>
References: <508298@nixpkgs.nixlore.dev> <508298.patch.f91d7d8520a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508298#discussion_r3060902540
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
> @@ -51,8 +51,12 @@ tcl.mkTclDerivation rec {
> [...]
> -  env = lib.optionalAttrs stdenv.cc.isGNU {
> -    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -std=gnu17";
> +  env = {
> +    NIX_CFLAGS_COMPILE =
> +      # Autoconf 2.73 defaults to C23, but Expect uses K&R style function declarations.
> +      "-std=gnu17"
> +      # Needed to avoid errors when building with GCC 15.
> +      + lib.optionalString stdenv.cc.isGNU " -Wno-error=incompatible-pointer-types";

Minor nit: instead of adding the space "by hand", maybe it's cleaner to use
```
NIX_CFLAGS_COMPILE = toString ([
  # Autoconf 2.73 defaults to C23, but Expect uses K&R style function declarations.
  "-std=gnu17"
] ++ lib.optionals stdenv.cc.isGNU [
  # Needed to avoid errors when building with GCC 15.
  "-Wno-error=incompatible-pointer-types"
]);

I've used that pattern a lot while moving env variables into env throughout nixpkgs.
