From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: do not match pkgs.openresty as some modules like brotli add buildInputs
Date: Sun, 12 Jul 2026 12:48:11 +0000
Message-ID: <540905.rc3566325010@nixpkgs.nixlore.dev>
In-Reply-To: <540905.patch.4080106f0b76@nixpkgs.nixlore.dev>
References: <540905@nixpkgs.nixlore.dev> <540905.patch.4080106f0b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540905#discussion_r3566325010
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1617,8 +1617,7 @@ in
>            MemoryDenyWriteExecute =
>              !(
>                (builtins.any (mod: (mod.allowMemoryWriteExecute or false)) cfg.package.modules)
> -              || cfg.lua.enable
> -              || (cfg.package == pkgs.openresty)
> +              || (cfg.package.pname == "openresty")

Also, isn't `lib.getName` generally the preferred way of doing this?
