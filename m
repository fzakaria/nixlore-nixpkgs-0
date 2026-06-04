From: "mkoppmann" <mkoppmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 04 Jun 2026 20:14:05 +0000
Message-ID: <527621.rc3358611011@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3358611011
X-GitHub-Login: mkoppmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,474 @@
> [...]
> +    ];
> +
> +    systemd.services.matrix-authentication-service = rec {
> +      after = optional cfg.createDatabase "postgresql.service" ++ cfg.serviceDependencies;
> +      wants = after;
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "matrix-authentication-service";

How about using `DynamicUser = true` instead?
