From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Fri, 12 Sep 2025 10:11:45 +0000
Message-ID: <442324.rc2343742085@nixpkgs.nixlore.dev>
In-Reply-To: <442324.patch.e4fd3218d1cd@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev> <442324.patch.e4fd3218d1cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#discussion_r2343742085
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -231,12 +243,17 @@ in
> [...]
>        inherit (cfg) environment;
>      };
> +
> +    users.groups."${cfg.group}" = { };
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      group = cfg.group;
> +    };

Usually we create the user and group if they are the default values (here lldap and lldap) and not otherwise. Can you put those two statements individually in an if statement?
