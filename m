From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: only use branch-merged tags
Date: Fri, 17 Apr 2026 16:42:52 +0000
Message-ID: <510948.rc3101850008@nixpkgs.nixlore.dev>
In-Reply-To: <510948.rc3101516097@nixpkgs.nixlore.dev>
References: <510948@nixpkgs.nixlore.dev> <510948.rc3101516097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510948#discussion_r3101850008
X-GitHub-Login: PerchunPak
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

I mean, how do you batch plugins?
