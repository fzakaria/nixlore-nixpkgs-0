From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Sat, 13 Dec 2025 16:50:53 +0000
Message-ID: <470251.rc2616409508@nixpkgs.nixlore.dev>
In-Reply-To: <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.patch.4a660f857d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2616409508
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -125,6 +130,42 @@ def latest_commit(self) -> tuple[str, datetime]:
> [...]
> +    @retry(urllib.error.URLError, tries=4, delay=3, backoff=2)
> +    def get_latest_tag(self) -> str | None:
> +        try:
> +            cmd = [
> +                "git", "ls-remote", "--tags", "--refs",
> +                "--sort=-version:refname",
> +                self.uri
> +            ]

Q: Will this list _all_ tags on the remote, or all tags that are _ancestors_ of `self`?

Ideally, we want to ignore unrelated tags on other branches, e.g. releases on long-term maintenance branches.

We only care about tags that are in the specified commit's actual history.
