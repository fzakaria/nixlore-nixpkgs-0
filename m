From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.adbc-driver-manager: init at 1.11.0
Date: Sun, 05 Jul 2026 09:47:08 +0000
Message-ID: <534632.rc3524647942@nixpkgs.nixlore.dev>
In-Reply-To: <534632.patch.afb9cd82ef49@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev> <534632.patch.afb9cd82ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632#discussion_r3524647942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-adbc/package.nix b/pkgs/by-name/ar/arrow-adbc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  cmakeFlags = map (driver: lib.cmakeBool driver true) [
> +    "ADBC_DRIVER_FLIGHTSQL"
> +    "ADBC_DRIVER_MANAGER"
> +    "ADBC_DRIVER_POSTGRESQL"
> +    "ADBC_DRIVER_SQLITE"
> +    "ADBC_DRIVER_SNOWFLAKE"
> +    "ADBC_DRIVER_BIGQUERY"
> +  ];

```suggestion
  cmakeFlags = map (driver: lib.cmakeBool "ADBC_DRIVER_${driver}" true) [
    "FLIGHTSQL"
    "MANAGER"
    "POSTGRESQL"
    "SQLITE"
    "SNOWFLAKE"
    "BIGQUERY"
  ];
```
Pure stylistic suggestion, feel free to ignore.

Also, ideally keep sorted.
