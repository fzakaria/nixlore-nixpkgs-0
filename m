From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] provide client packages for all mysql-ish database flavours
Date: Wed, 24 Jun 2026 21:07:59 +0000
Message-ID: <535075.rc3470322472@nixpkgs.nixlore.dev>
In-Reply-To: <535075.patch.2fd02739f9c8@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev> <535075.patch.2fd02739f9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075#discussion_r3470322472
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
> @@ -61,18 +61,18 @@ let
> [...]
> -                  ''
> -                    CREATE USER 'testuser3'@'localhost' IDENTIFIED BY 'secure';
> -                    GRANT ALL PRIVILEGES ON testdb3.* TO 'testuser3'@'localhost';
> -                  ''
> -                else
> +                if config.services.mysql.package.pname == "mariadb" then
>                    ''
>                      ALTER USER root@localhost IDENTIFIED WITH unix_socket;

To be fair, I do not understand why such a user socket auth setup is required for mariadb *just in the test code* rather than in the module itself, like done for mysql.
I'd like to get an opinion on this from a mariadb maintainer.  @Conni2461 @dasJ @helsinki-Jo @thoughtpolice
