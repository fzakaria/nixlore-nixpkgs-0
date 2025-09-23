From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Tue, 23 Sep 2025 23:09:10 +0000
Message-ID: <428742.rc2373646647@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2373646647
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> +    popd
> +
> +    # This is insanely hacky, I don't even really understand why this has to be
> +    # the way it is...
> +    pushd app/node_modules/desktop-notifications
> +    yarnOfflineCache="$cacheDesktopNotifications" yarnConfigHook
> +    npm_config_nodedir="${nodejs}" yarn --offline install
> +    popd

It is possible that some install scripts are not run due to `--ignore-scripts` in `yarnConfigHook`. Look at `app/node_modules/desktop-notifications/package.json` and check the scripts named `preinstall`, `install`, or `postinstall` (if there are any). Another command worth trying is `npm rebuild desktop-notifications`.
