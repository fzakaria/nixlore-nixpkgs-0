From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sat, 10 Oct 2026 00:38:28 +0000
Message-ID: <549682.rc4235661010@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4233814318@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4233814318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4235661010
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,351 @@
> [...]
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" ];
> +      };
> +    };
> +
> +    services.mysql = {
> +      enable = true;
> +      package = pkgs.mariadb;

Removing this can result in an eval error as the mysql package does not have a default package version.

Looking at other modules which use mysql, I decided to follow their approach (which is using `mkDefault pkgs.mariadb`) rather than potentially cause eval errors for users.
