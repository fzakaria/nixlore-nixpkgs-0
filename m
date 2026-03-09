From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: only create systemd units when used
Date: Mon, 09 Mar 2026 20:18:42 +0000
Message-ID: <498320.rc2907724615@nixpkgs.nixlore.dev>
In-Reply-To: <498320.patch.4a4cbabd3ee0@nixpkgs.nixlore.dev>
References: <498320@nixpkgs.nixlore.dev> <498320.patch.4a4cbabd3ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498320#discussion_r2907724615
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
> @@ -101,6 +102,7 @@ in
>      systemd.services = {
>        # Service executed before suspending/hibernating.
>        pre-sleep = {
> +        enable = cfg.powerDownCommands != "";

The doc says, that `enable` do 
> If set to false, this unit will be a symlink to /dev/null. This is primarily useful to prevent specific template instances (e.g. serial-getty@ttyS0) from being started. Note that enable=true does not make a unit start by default at boot; if you want that, see wantedBy."

Don't you think it would be cleaner to do some mkIf on the systemd services/targets to completely not define them if the string is empty?
