From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Mon, 15 Sep 2025 11:36:27 +0000
Message-ID: <442324.rc2348717907@nixpkgs.nixlore.dev>
In-Reply-To: <442324.rc2343742085@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev> <442324.rc2343742085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#discussion_r2348717907
X-GitHub-Login: bendlas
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

Considering that systemd has logic to transition between static and dynamic users (see my other review comment), I'm wondering if we need to create the system user here at all ...

Anybody needing static users for secret management can introduce them in their own config (in fact, I've been running with static users forever), and everybody else can enjoy the security benefits of dynamic users.

Does that seem reasonable?
