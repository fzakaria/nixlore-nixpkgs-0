From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgbackrest: 2.55.1 -> 2.56.0
Date: Wed, 17 Sep 2025 12:14:30 +0000
Message-ID: <443717.rc2355314417@nixpkgs.nixlore.dev>
In-Reply-To: <443717@nixpkgs.nixlore.dev>
References: <443717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443717#discussion_r2355314417
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
> @@ -77,6 +79,11 @@ in
>        """))
>  
>        with subtest("backup/restore works with local instance/remote repo (SFTP)"):
> +        # Create and set permissions for the lock file directory
> +        primary.succeed("mkdir -p /tmp/pgbackrest")
> +        primary.succeed("chown pgbackrest:pgbackrest /tmp/pgbackrest")
> +        primary.succeed("chmod 770 /tmp/pgbackrest")
> +

Just fixing up the test in some way... will only hide the issue, right?

We need to make sure that this stuff will continue to work for those actually *using* it, too.
