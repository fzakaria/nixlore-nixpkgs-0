From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-plugin-update: updated plugin versioning; vimPlugins: update on 2025-12-15
Date: Mon, 15 Dec 2025 17:41:12 +0000
Message-ID: <470251.rc2620294599@nixpkgs.nixlore.dev>
In-Reply-To: <470251.rc2616409508@nixpkgs.nixlore.dev>
References: <470251@nixpkgs.nixlore.dev> <470251.rc2616409508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470251#discussion_r2620294599
X-GitHub-Login: khaneliman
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

added fixme
