From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Sat, 15 Aug 2026 13:33:17 +0000
Message-ID: <551820.rc3789456706@nixpkgs.nixlore.dev>
In-Reply-To: <551820.rc3773388293@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.rc3773388293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3789456706
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -10,7 +11,15 @@
> [...]
> +  # providing prettier plugins (can be used in combination):
> +  # adding plugins that can be loaded by name via `.prettierrc` config
> +  # works better with other non-nix prettier users
> +  # e.g. `prettier.override { plugins = [ pkgs.prettier-plugin-go-template ]; }`
>    plugins ? [ ],
> +  # adding plugins via the `--plugin` flag which will auto load them
> +  # e.g. prettier.override { plugins-always-on = [ pkgs.prettier-plugin-go-template ]; }
> +  plugins-always-on ? [ ],

Just to clarify, the whole reason why #341798 is an issue in the first-place is because loading a plugin like `--plugin=/nix/store/some/path/index.js` indeed would load `whatever-plugin` but prettier has no idea that it's actually called `whatever-plugin`
So when the config explicitly asks for it to load `whatever-plugin` it will look for that in the path (by default just relative `node_modules`, with the patch also on `NIXPKGS_PRETTIER_PLUGINs_PATH` for the directory `whatever-plugin`)
It also means with this change doing `prettier --plugin=whatever-plugin` would also work for instantly loading the plugin (when using the `plugin` override) but doing the same for the old `plugins-always-on` approach will always error out saying it couldn't find the plugin even though it is indeed loaded.
