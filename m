From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 11:12:58 +0000
Message-ID: <470251.rc2618984435@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2618847949@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2618847949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2618984435
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -204,6 +263,104 @@ def latest_commit(self) -> tuple[str, datetime]:
> [...]
>  
> +    def _execute_graphql(self, query: str, variables: dict) -> dict:
> +        graphql_url = "https://api.github.com/graphql"
> +
> +        payload = json.dumps({
> +            "query": query,
> +            "variables": variables
> +        }).encode("utf-8")

> Could you please run ruff?

We should refrain from commenting on people's preferred formatting styles. This just adds unnecessary work for authors _and_ reviewers.

Instead, efforts should be made to add formatting rules to Nixpkgs's `treefmt` [configuration](https://github.com/NixOS/nixpkgs/blob/ccc7f489ffd484a02e42fc43cad0923966b38de5/ci/default.nix#L33-L151).
