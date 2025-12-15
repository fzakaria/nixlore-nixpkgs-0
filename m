From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 12:03:10 +0000
Message-ID: <470251.rc2619128242@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2618847949@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2618847949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2619128242
X-GitHub-Login: PerchunPak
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

We already use ruff for this script, it is in the dev requirements, and there used to be a comment at the top of the file with instructions for running a formatter, linter, and type checker (although nothing worked except for the first one)

I will look into adding ruff to the treefmt config, but I am sure there is a reason why it hasn't been done already
