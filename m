From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 14:33:12 +0000
Message-ID: <444225.rc2455363364@nixpkgs.nixlore.dev>
In-Reply-To: <444225.rc2455049178@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.rc2455049178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2455363364
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -68,8 +68,14 @@ buildPythonPackage rec {
>    ++ lib.flatten (builtins.attrValues optional-dependencies);
>    versionCheckProgramArg = "--version";
>  
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +  '';
> +

@onnimonni if we end up retaining the three additional fixes after having dropped `sqlfmt` and `harlequin`, maybe you should change the PR title to 

```
duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
```

so it will be easily searchable in the future.
