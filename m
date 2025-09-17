From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgbackrest: 2.55.1 -> 2.56.0
Date: Wed, 17 Sep 2025 12:32:07 +0000
Message-ID: <443717.rc2355360249@nixpkgs.nixlore.dev>
In-Reply-To: <443717.r3234211481@nixpkgs.nixlore.dev>
References: <443717@nixpkgs.nixlore.dev> <443717.r3234211481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443717#discussion_r2355360249
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
> @@ -16,6 +16,8 @@ in
>        ...
>      }:
>      {
> +      users.users.postgres.extraGroups = [ "pgbackrest" ];

This should already be the case in the SFTP case, because the module sets:

```
        users.groups.pgbackrest.members = [ "postgres" ];
```
