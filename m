From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meek: enable structuredAttrs
Date: Mon, 30 Nov 2026 11:10:00 +0000
Message-ID: <595275.rc4738307811@nixpkgs.nixlore.dev>
In-Reply-To: <595275.rc4737328808@nixpkgs.nixlore.dev>
References: <595275@nixpkgs.nixlore.dev> <595275.rc4737328808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595275#discussion_r4738307811
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meek/package.nix b/pkgs/by-name/me/meek/package.nix
> @@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
>    pname = "meek";
>    version = "0.38.0";
>  
> +  __structuredAttrs = true;

Put it directly above `meta`, which seems to be the other common position. Note that for go in particular, `strictDeps` is set by default and `__structuredAttrs` will be soon at which point all explicitly set flags will be removed.
