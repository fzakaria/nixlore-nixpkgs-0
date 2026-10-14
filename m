From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.harlequin-odbc: init at 0.4.0 and add flag
Date: Wed, 14 Oct 2026 15:17:29 +0000
Message-ID: <527799.rc4272681852@nixpkgs.nixlore.dev>
In-Reply-To: <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
References: <527799@nixpkgs.nixlore.dev> <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527799#discussion_r4272681852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-odbc/default.nix b/pkgs/development/python-modules/harlequin-odbc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  dependencies = [
> +    pyodbc
> +  ]
> +  ++ lib.optional (pythonAtLeast "3.14") duckdb;

```suggestion
  ++ lib.optionals (pythonAtLeast "3.14") [
    duckdb
  ];
```
Avoid using `lib.optional`.
