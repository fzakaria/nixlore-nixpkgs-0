From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Wed, 24 Sep 2025 17:14:21 +0000
Message-ID: <428742.rc2376481937@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc2373651880@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc2373651880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2376481937
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> +    patchShebangs node_modules
> +    patchShebangs app/node_modules
> +    patchShebangs app/node_modules/desktop-notifications/node_modules
> +
> +    # use git from nixpkgs instead of an automatically downloaded one by dugite
> +    echo > app/node_modules/dugite/script/download-git.js
> +    cp -r ${git} app/node_modules/dugite/git
> +    chmod -R +w app/node_modules/dugite/git

Oh so I suppose this error `'lfs' is not a git command` at run time is fixable here?
