From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:41:24 +0000
Message-ID: <456521.rc3806088158@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.33fdacd46232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3806088158
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pterodactyl-wings.nix b/nixos/modules/services/misc/pterodactyl-wings.nix
> @@ -0,0 +1,427 @@
> [...]
> +      }
> +      {
> +        assertion = cfg.token != null || cfg.tokenFile != null;
> +        message = "must set either services.pterodactyl.wings.token or services.pterodactyl.wings.tokenFile";
> +      }
> +    ];
> +
> +    virtualisation.docker.enable = true;

We shouldn't hardcode docker on

https://github.com/pterodactyl/wings/blob/d6116827313dae176ddf4741e233554392993398/CHANGELOG.md?plain=1#L125

We should at least have a setting like `containerRuntime` where the only option we offer ATM `= "docker";` and then turn docker on if that matches (which it always will until we implement and test podman support, would also need to adjust `after`, `requires`, `partOf` but we could save that for when implementing podman support)
