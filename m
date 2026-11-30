From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meek: enable structuredAttrs
Date: Mon, 30 Nov 2026 09:44:24 +0000
Message-ID: <595275.rc4737328808@nixpkgs.nixlore.dev>
In-Reply-To: <595275.patch.e7aa184a8b17@nixpkgs.nixlore.dev>
References: <595275@nixpkgs.nixlore.dev> <595275.patch.e7aa184a8b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595275#discussion_r4737328808
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meek/package.nix b/pkgs/by-name/me/meek/package.nix
> @@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
>    pname = "meek";
>    version = "0.38.0";
>  
> +  __structuredAttrs = true;

Don't create more space between `version` and `src`. This can lead to the `version` string and the `hash` of the `src` to not reach the same diff hunks and then someone might accidently not notice that a mismatched version-hash pair is in Nixpkgs. Please put `__structuredAttrs` and/or `strictDeps` below the `vendorHash`.
