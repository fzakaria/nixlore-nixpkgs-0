From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: trigger device readiness
Date: Fri, 31 Jul 2026 20:43:49 +0000
Message-ID: <530286.rc3693256439@nixpkgs.nixlore.dev>
In-Reply-To: <530286.patch.a8f871c14831@nixpkgs.nixlore.dev>
References: <530286@nixpkgs.nixlore.dev> <530286.patch.a8f871c14831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530286#discussion_r3693256439
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -106,6 +106,11 @@ let
>            description = "Path of the device or swap file.";
>          };
>  
> +        isDevice = mkOption {
> +          default = lib.substring 0 5 config.device == "/dev/";

Why not using realDevice here? This was also suggested in the [comment](https://github.com/NixOS/nixpkgs/issues/524389#issuecomment-4640418063) of #524389.

Or might use `(sw.isDevice || sw.randomEncryption.enable)` below.

The current fix still fails when using a swap file together with random encryption.
