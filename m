From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sun, 19 Apr 2026 15:19:29 +0000
Message-ID: <510468.rc3107044112@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3106536951@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3106536951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3107044112
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -273,48 +328,58 @@ def _execute_graphql(self, query: str, variables: dict) -> dict:
> [...]
> -        if "committedDate" in target:
> -            commit_date_str = target["committedDate"]
> -        elif "target" in target and "committedDate" in target["target"]:
> -            commit_date_str = target["target"]["committedDate"]
> +    @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
> +    def _get_recent_tags_from_atom(self) -> list[str]:
> +        tags_url = self.url("tags.atom")
> +        tags_req = make_request(tags_url, self.token)

This is also just a degraded path fallback to ensure that the updater can work when hitting auth errors / rate limiting. The normal path is going to use the GraphQL endpoint for tags by commit date.
