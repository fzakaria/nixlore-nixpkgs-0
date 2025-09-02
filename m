From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunar: add package option, minor cleanup
Date: Tue, 02 Sep 2025 16:09:40 +0000
Message-ID: <438916.rc2316558441@nixpkgs.nixlore.dev>
In-Reply-To: <438916.patch.fd7afdec8380@nixpkgs.nixlore.dev>
References: <438916@nixpkgs.nixlore.dev> <438916.patch.fd7afdec8380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438916#discussion_r2316558441
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunar.nix b/nixos/modules/programs/thunar.nix
> @@ -7,7 +7,7 @@
>  
>  let
>    cfg = config.programs.thunar;
> -
> +  package = cfg.package.override { thunarPlugins = cfg.plugins; };

i'm personally more of a `cfg.finalPackage` fan, akin to https://github.com/NixOS/nixpkgs/blob/7c815e513adbf03c9098b2bd230c1e0525c8a7f9/nixos/modules/services/x11/window-managers/qtile.nix#L58-L63
