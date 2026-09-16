From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Wed, 16 Sep 2026 20:42:18 +0000
Message-ID: <544604.rc4030581573@nixpkgs.nixlore.dev>
In-Reply-To: <544604.rc4018671273@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.rc4018671273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4030581573
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hindsight-api-slim/default.nix b/pkgs/development/python-modules/hindsight-api-slim/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +      runCommand "${finalAttrs.pname}-cli-help-test"
> +        {
> +          nativeBuildInputs = [ finalAttrs.finalPackage ];
> +        }
> +        ''
> +          hindsight-api --help
> +          touch $out
> +        '';

versionCheckHook isn't implementable here: the `hindsight-api` CLI is argparse-based with no `--version` flag (hindsight_api/main.py defines only host/port/log-level/reload/workers/access-log/proxy/ssl/daemon), so the check would exit 2. The `--help` passthru test stays, and the import check moved from the `import-test` passthru override into the main derivation via `pythonImportsCheck` so it now runs on every build.
