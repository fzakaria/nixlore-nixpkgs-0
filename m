From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Wed, 19 Aug 2026 08:14:24 +0000
Message-ID: <456521.rc3811223252@nixpkgs.nixlore.dev>
In-Reply-To: <456521.rc3806088158@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.rc3806088158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3811223252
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

I understand it says it's unreliable which is why I'm suggesting we currently have the only option as `"docker"`, then we have half the infrastructure there for finishing implementing support for podman when it's ready.
