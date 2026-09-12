From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Sat, 12 Sep 2026 12:11:07 +0000
Message-ID: <548689.rc3996159571@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3996159571
X-GitHub-Login: 7c6f434c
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

Does this auto-allowlist the demo agent, or do DM modules without a separate agent ID need to explicitly allow it?
