From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 25 Sep 2025 09:17:43 +0000
Message-ID: <444225.rc2378389156@nixpkgs.nixlore.dev>
In-Reply-To: <444225.patch.61aacedd9286@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.patch.61aacedd9286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2378389156
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -2,67 +2,108 @@
> [...]
>  
> -  postPatch = (duckdb.postPatch or "") + ''
> -    # we can't use sourceRoot otherwise patches don't apply, because the patches apply to the C++ library
> -    cd tools/pythonpkg
> +  src = fetchFromGitHub {
> +    owner = "duckdb";
> +    repo = "duckdb-python";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
