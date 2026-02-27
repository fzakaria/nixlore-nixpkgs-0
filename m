From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgres-language-server: 0.20.0 -> 0.21.0
Date: Fri, 27 Feb 2026 21:12:33 +0000
Message-ID: <492585.rc2866228505@nixpkgs.nixlore.dev>
In-Reply-To: <492585.patch.1c2391493a91@nixpkgs.nixlore.dev>
References: <492585@nixpkgs.nixlore.dev> <492585.patch.1c2391493a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492585#discussion_r2866228505
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
> @@ -41,15 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    "--skip=syntax_error"
> -    # Requires a database connection
> -    "--skip=test_cli_check_command"
> -    "--skip=dblint_detects_issues_snapshot"
> -    "--skip=dblint_empty_database_snapshot"
> -  ];
> +  # Many tests are integration tests requiring a running Postgres instance
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```
If applicable.
