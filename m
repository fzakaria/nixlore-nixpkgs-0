From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 04 Jun 2026 19:44:45 +0000
Message-ID: <524420.rc3358457351@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3358457351
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,319 @@
> [...]
> +    openFirewall = mkEnableOption "firewall rules for Pelican";
> +
> +    domain = mkOption {
> +      type = types.str;
> +      description = "the domain where the users access the panel. must be reachable from the wings nodes.";
> +    };
> +
> +    configuration = mkOption {

I’d prefer this option be named `env` or `environment` since that conveys the underlying config change clearly. Not a hill I’ll die on, but wanted to gather other opinions.

Tangential, but nixpkgs should come up with conventions for such module options as well (similar to `xyz.settings`
