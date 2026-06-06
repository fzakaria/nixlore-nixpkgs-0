From: "mkoppmann" <mkoppmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Sat, 06 Jun 2026 22:18:28 +0000
Message-ID: <527621.rc3368359882@nixpkgs.nixlore.dev>
In-Reply-To: <527621.rc3358611011@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.rc3358611011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3368359882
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

I’m fine with your solution too. :)

It was working in my custom module though, that’s why I recommended it. I couldn’t really find any official NixOS recommendations if dynamic users are generally preferred or not.

https://github.com/mkoppmann/nixos-configuration/blob/main/nixos-modules/matrix-authentication-service.nix
