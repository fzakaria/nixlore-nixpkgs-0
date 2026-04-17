From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: only use branch-merged tags
Date: Fri, 17 Apr 2026 15:43:16 +0000
Message-ID: <510948.rc3101522617@nixpkgs.nixlore.dev>
In-Reply-To: <510948.rc3101516097@nixpkgs.nixlore.dev>
References: <510948@nixpkgs.nixlore.dev> <510948.rc3101516097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510948#discussion_r3101522617
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py b/pkgs/development/python-modules/nixpkgs-plugin-update/nixpkgs-plugin-update/src/nixpkgs_plugin_update/__init__.py
> @@ -183,6 +158,38 @@ def get_latest_tag(self) -> str | None:
> [...]
> +                "--quiet",
> +                "--filter=tree:0",
> +                "--tags",
> +                self.uri,
> +                self.branch,
> +            ]
> +            log.debug("Fetching branch history and tags with: %s", fetch_cmd)
> +            subprocess.check_output(fetch_cmd, stderr=subprocess.STDOUT, timeout=30)

Not sure, didn't notice a difference but didn't profile specifics. Focus was just accuracy. It could definitely be optimized for speed later, but I usually just kick off multiple updaters and don't pay attention.
