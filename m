From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 13:34:47 +0000
Message-ID: <510468.rc3093565803@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3091642767@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3091642767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3093565803
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -126,11 +126,29 @@ def has_submodules(self) -> bool:
> [...]
> +    def resolve_ref(self, ref: str) -> tuple[str, datetime]:
> +        loaded = self._prefetch(ref, fetch_submodules=False)
> +        updated = datetime.strptime(loaded["date"], "%Y-%m-%dT%H:%M:%S%z")
> +        return loaded["rev"], updated
> +
> +    @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
> +    def resolve_tag(self, tag: str) -> tuple[str, datetime]:
> +        for ref in (f"{GIT_TAGS_PREFIX}{tag}", tag):

You mean this function may get `refs/tags/foo` as an argument? Okay then, makes sense
