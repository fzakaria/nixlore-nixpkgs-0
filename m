From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Sat, 12 Sep 2026 18:50:28 +0000
Message-ID: <548689.rc3997201271@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3996159571@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3996159571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3997201271
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,341 @@
> [...]
> +              type = lib.types.nullOr (lib.types.listOf lib.types.str);
> +              default = [
> +                "gnome-shell"
> +                "io.elementary.desktop.agent-geoclue2"
> +              ]
> +              ++ lib.optionals cfg.demoAgent.enable [
> +                "geoclue-demo-agent"
> +              ];

The comment is accurate. Note that COSMIC explicitly *disables* the demo agent (to prevent the systemd service), and then enables it in the whitelist again (because COSMIC internally does use the demo agent).

The default whitelist is meant to copy the value from the upstream config (minus phosh and lipstick, as those are for phones), plus the demo agent when enabled. I think it could also make sense to always include the demo agent in the list (regardless of whether it is enabled), but I'll let the module maintainers make (or ask for) that change.
