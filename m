From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: enable structuredAttrs for libc, move env variable into env for patchelf
Date: Wed, 12 Aug 2026 14:06:25 +0000
Message-ID: <551835.rc3767140224@nixpkgs.nixlore.dev>
In-Reply-To: <551835.rc3766913238@nixpkgs.nixlore.dev>
References: <551835@nixpkgs.nixlore.dev> <551835.rc3766913238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551835#discussion_r3767140224
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -519,12 +519,13 @@ in
> [...]
> -            NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or "") + " -static-libstdc++";
> -          }
> -        );
> +        patchelf = super.patchelf.overrideAttrs (previousAttrs: {
> +          env =
> +            previousAttrs.env or { }
> +            // lib.optionalAttrs super.stdenv.hostPlatform.isMusl {
> +              NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + " -static-libstdc++";

Okay, and I see that mkDerivation will throw an error if that were to occur. Thanks!
