From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-{community,experimental,mongodb}: fixes
Date: Sat, 03 Jan 2026 10:09:11 +0000
Message-ID: <476504.rc2658838245@nixpkgs.nixlore.dev>
In-Reply-To: <476504.patch.7cf7013430de@nixpkgs.nixlore.dev>
References: <476504@nixpkgs.nixlore.dev> <476504.patch.7cf7013430de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476504#discussion_r2658838245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
> @@ -107,6 +108,10 @@ buildPythonPackage rec {
>      # flaky
>      "test_llm_caching"
>      "test_llm_caching_async"
> +  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Triggered by https://github.com/Mause/duckdb_engine/issues/1379
> +    "test_table_info"
> +    "test_sql_database_run"
>    ];

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # Triggered by https://github.com/Mause/duckdb_engine/issues/1379
    "test_table_info"
    "test_sql_database_run"
];
```
