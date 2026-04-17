From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-plugin-update: only use branch-merged tags
Date: Fri, 17 Apr 2026 16:45:39 +0000
Message-ID: <510948.rc3101866226@nixpkgs.nixlore.dev>
In-Reply-To: <510948.rc3101516097@nixpkgs.nixlore.dev>
References: <510948@nixpkgs.nixlore.dev> <510948.rc3101516097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510948#discussion_r3101866226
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

Sorry, not sure if I understand the question. I was just explaining I didn't notice a performance impact because I don't sit and watch the updaters. I have a [script](https://github.com/khaneliman/khanelinix/blob/5da70c240e8bc06245982d6236cfc9713781ba14/flake/apps/scripts/update_plugins.py) I use on days I do the plugin updates for various package sets. It will spawn separate worktrees and kick off the `nix run .#XUPDATER` for each of the package sets. Then I just watch the progress and go through my normal build/fix/pr process for each branch that gets created.
