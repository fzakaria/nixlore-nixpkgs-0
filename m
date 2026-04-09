From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: force C standard to gnu17 for all compilers
Date: Thu, 09 Apr 2026 17:16:53 +0000
Message-ID: <508298.rc3059513830@nixpkgs.nixlore.dev>
In-Reply-To: <508298.patch.f91d7d8520a5@nixpkgs.nixlore.dev>
References: <508298@nixpkgs.nixlore.dev> <508298.patch.f91d7d8520a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508298#discussion_r3059513830
X-GitHub-Login: sepointon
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

Before, `--std` is being passed second, but with this patch it's being passed first. I think that difference is causing the Linux mass rebuild and probably they wouldn't be happening if you swapped the order.
