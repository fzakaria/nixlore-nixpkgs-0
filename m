From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lksctp-tools: enable strictDeps, enable structuredAttrs, modernize
Date: Sun, 08 Nov 2026 15:04:14 +0000
Message-ID: <584746.rc4506661378@nixpkgs.nixlore.dev>
In-Reply-To: <584746.patch.a847cee64a3b@nixpkgs.nixlore.dev>
References: <584746@nixpkgs.nixlore.dev> <584746.patch.a847cee64a3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584746#discussion_r4506661378
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lk/lksctp-tools/package.nix b/pkgs/by-name/lk/lksctp-tools/package.nix
> @@ -12,14 +13,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    rev = "v${finalAttrs.version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-+vbdNvHuJLYp901QgtBzMejlbzMyr9Z1eXxR3Zy7eAE=";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
>  
> +  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;

Out of curiosity: what is that needed for?
