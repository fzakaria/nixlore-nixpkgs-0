From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Mon, 12 Jan 2026 13:45:10 +0000
Message-ID: <454600.rc2682342870@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2682342870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
> @@ -0,0 +1,129 @@
> [...]
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.nylon-wg;
> +  # Is there a better way? lib.isPath does not work

isPath checks the variable type which is probably always string here.

I would recommend to copy https://github.com/nix-community/home-manager/blob/a35f6b60430ff0c7803bd2a727df84c87569c167/modules/programs/ssh.nix#L19 as that is maybe faster as the regex here.
