From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hedgedoc: add configureNginx option
Date: Thu, 24 Jul 2025 06:28:58 +0000
Message-ID: <427898.rc2227555188@nixpkgs.nixlore.dev>
In-Reply-To: <427898.patch.7259b7ca6739@nixpkgs.nixlore.dev>
References: <427898@nixpkgs.nixlore.dev> <427898.patch.7259b7ca6739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427898#discussion_r2227555188
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -47,6 +47,12 @@ in
>      package = lib.mkPackageOption pkgs "hedgedoc" { };
>      enable = lib.mkEnableOption "the HedgeDoc Markdown Editor";
>  
> +    configureNginx = lib.mkOption {

This option is useless, I guess you forgot adding `lib.mkIf cfg.configureNginx.enable { ... }` ?
