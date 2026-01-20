From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scrutiny*: 0.8.1 -> 1.9.1; change upstream; add new ZFS collector
Date: Tue, 20 Jan 2026 00:21:44 +0000
Message-ID: <481809.rc2706372643@nixpkgs.nixlore.dev>
In-Reply-To: <481809.patch.ebb56c84be90@nixpkgs.nixlore.dev>
References: <481809@nixpkgs.nixlore.dev> <481809.patch.ebb56c84be90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481809#discussion_r2706372643
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -191,6 +191,63 @@ in
>            };
>          };
>        };
> +      zfs-collector = {
> +        enable = mkEnableOption "the Scrutiny ZFS metrics collector" // {
> +          default = cfg.enable;

This should probably default to whether the user has ZFS enabled on their system, but I'm not sure how to check that
