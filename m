From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: create user and group
Date: Mon, 15 Sep 2025 11:30:18 +0000
Message-ID: <442324.rc2348705318@nixpkgs.nixlore.dev>
In-Reply-To: <442324.patch.e4fd3218d1cd@nixpkgs.nixlore.dev>
References: <442324@nixpkgs.nixlore.dev> <442324.patch.e4fd3218d1cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442324#discussion_r2348705318
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -231,12 +243,17 @@ in
>          StateDirectoryMode = "0750";
>          WorkingDirectory = "%S/lldap";
>          UMask = "0027";
> -        User = "lldap";
> -        Group = "lldap";
> -        DynamicUser = true;
> +        User = cfg.user;
> +        Group = cfg.group;

From https://0pointer.net/blog/dynamic-users-with-systemd.html

> If you pick a user name with User= and combine it with DynamicUser= and the user already exists statically it will be used for the service and the dynamic user logic is automatically disabled. This permits automatic up- and downgrades between static and dynamic UIDs.
