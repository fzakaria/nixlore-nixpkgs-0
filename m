From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Tue, 23 Sep 2025 23:16:19 +0000
Message-ID: <428742.rc2373655756@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2373655756
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> +    chmod -R +w app/node_modules/dugite/git
> +
> +    # yarnConfigHook never runs lifecycle scripts so yeah this is what you get
> +    # I guess
> +    # This _has_ to be simpler no?
> +    for native in fs-admin keytar desktop-trampoline; do
> +      npm_config_nodedir="${nodejs}" yarn --offline --cwd app/node_modules/$native build
> +    done

`npm rebuild` can rebuild all native modules at once.

By the way, because `npm_config_nodedir="${nodejs}"` has appeared multiple times in this package, maybe consider using `env.npm_config_nodedir = nodejs.out;` instead? Also, why is it `nodejs` instead of `electron.headers`?
