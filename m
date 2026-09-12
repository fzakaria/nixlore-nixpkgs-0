From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Sat, 12 Sep 2026 18:43:09 +0000
Message-ID: <548689.rc3997181468@nixpkgs.nixlore.dev>
In-Reply-To: <548689.rc3996159571@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.rc3996159571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3997181468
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

True, but COSMIC module is made to set `services.geoclue2.demoAgent.enable` then also add the agent ID to the list; is this future proofing or am I misunderstanding? The comment there is left to still claim that the second step is necessary.

https://github.com/NixOS/nixpkgs/pull/548689/changes#diff-bf85e309f90a16c4fcb030f1571d00853c3eee7f2a7a6764f02c4d891f304c5eR160-R162
