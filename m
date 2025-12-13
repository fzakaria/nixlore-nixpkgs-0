From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 16:54:34 +0000
Message-ID: <470251.rc2616411937@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2616411937
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -204,6 +245,36 @@ def latest_commit(self) -> tuple[str, datetime]:
>              updated = datetime.strptime(updated_tag.text, "%Y-%m-%dT%H:%M:%SZ")
>              return Path(str(url.path)).name, updated
>  
> +    @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
> +    def get_latest_tag(self) -> str | None:
> +        try:
> +            tags_url = f"https://api.github.com/repos/{self.owner}/{self.repo}/tags?per_page=1"

Strictly speaking, do we need to URL-encode `owner` and `repo` here to ensure they are properly escaped?

I assume it's _almost_ impossible for a GH owner/repo to contain URL-special-chars, but it's still worth considering the correct way to construct this URL.
