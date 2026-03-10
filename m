From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Tue, 10 Mar 2026 16:47:35 +0000
Message-ID: <498320.rc2913091387@nixpkgs.nixlore.dev>
In-Reply-To: <498320.rc2907724615@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev> <498320.rc2907724615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#discussion_r2913091387
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -101,6 +102,7 @@ in
>      systemd.services = {
>        # Service executed before suspending/hibernating.
>        pre-sleep = {
> +        enable = cfg.powerDownCommands != "";

You know, after thinking through this and reading the docs a bit more... I think empty scripts are the right approach.
