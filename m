From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.harlequin-postgres: fix build
Date: Mon, 23 Mar 2026 19:44:22 +0000
Message-ID: <502418.rc2977201116@nixpkgs.nixlore.dev>
In-Reply-To: <502418.patch.9d497d7c855d@nixpkgs.nixlore.dev>
References: <502418@nixpkgs.nixlore.dev> <502418.patch.9d497d7c855d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502418#discussion_r2977201116
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-postgres/default.nix b/pkgs/development/python-modules/harlequin-postgres/default.nix
> @@ -24,6 +25,7 @@ buildPythonPackage rec {
>    dependencies = [
>      psycopg
>      psycopg.pool
> +    duckdb
>    ];

```suggestion
  ]
  ++ lib.optional (pythonAtLeast "3.14") duckdb;
```

https://github.com/tconbeer/harlequin-postgres/blob/v1.3.0/pyproject.toml#L15
