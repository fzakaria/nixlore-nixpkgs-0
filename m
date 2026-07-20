From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] provide client packages for all mysql-ish database flavours
Date: Mon, 20 Jul 2026 10:36:47 +0000
Message-ID: <535075.rc3613630691@nixpkgs.nixlore.dev>
In-Reply-To: <535075.rc3470322472@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev> <535075.rc3470322472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075#discussion_r3613630691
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

@6543 Thanks for the general approval. Are you able to elaborate on what mariadb is aiming to achieve here?
