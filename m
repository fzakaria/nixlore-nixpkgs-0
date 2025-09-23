From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Tue, 23 Sep 2025 23:12:57 +0000
Message-ID: <428742.rc2373651880@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2373651880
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

I'm hesitant about this because this may break cross-compilation. The string-interpolated `git` may be built for the host platform instead of the build platform. However I am not familiar with cross-compilation myself, so feel free to disprove me about this.
