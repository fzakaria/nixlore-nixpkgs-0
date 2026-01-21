From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-serve: init declarative Tailscale services module
Date: Wed, 21 Jan 2026 23:20:21 +0000
Message-ID: <482230.rc2714688399@nixpkgs.nixlore.dev>
In-Reply-To: <482230.patch.b463561b2aa1@nixpkgs.nixlore.dev>
References: <482230@nixpkgs.nixlore.dev> <482230.patch.b463561b2aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482230#discussion_r2714688399
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -0,0 +1,145 @@
> [...]
> +        "tailscaled-set.service"
> +      ];
> +      wants = [ "tailscaled.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartTriggers = [ configFile ];
> +
> +      serviceConfig = {

Nit (can be done in future PRs): Simple services benefit greatly from service hardening. See [`systemd.service(5)`](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html) for all of the hardening and permission options to lock down this service as much as possible by just giving it the permissions that it absolutely needs. You can also use [`shh`](https://github.com/desbma/shh) to automatically build a hardening profile based on the behaviour of the service.
