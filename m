From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 10:38:54 +0000
Message-ID: <443620.rc2355079613@nixpkgs.nixlore.dev>
In-Reply-To: <443620.patch.d80d4a77b707@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev> <443620.patch.d80d4a77b707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#discussion_r2355079613
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -41,23 +41,36 @@ def flatten_data(json_data: dict) -> dict:
> [...]
>      """
> -    Loads all stats JSON files in the specified directory and extracts metrics.
> +    Loads all stats JSON files in the specified file or directory and extracts metrics.
> +    These stats JSON files are created by Nix when the `NIX_SHOW_STATS` environment variable is set.
> +
> +    If the provided path is a directory, it must have the structure $path/$system/$stats,
> +    where $path is the provided path, $system is some system from `lib.systems.examples`,
> +    and $stats is a stats JSON file.

I think `lib.systems.doubles` is correct, not `.examples`.
