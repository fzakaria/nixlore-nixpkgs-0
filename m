From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Sat, 15 Aug 2026 13:23:35 +0000
Message-ID: <551820.rc3789441461@nixpkgs.nixlore.dev>
In-Reply-To: <551820.rc3773388293@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.rc3773388293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3789441461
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

There is no precedence.

`--plugin ./to/a/path.js` instantly loads the plugin
providing the plugin via the path just means it can be loaded as requested.
Doing both just tries to load it twice.

I attempted doing both and prettier continued to work fine when I had:

1. a config using the plugin & explicitly asking via config to load the plugin by it's readable name from path
2. same config using the plugin but not asked via config to load the plugin by it's readable name from path

Prettier resolves the location of the plugin if necessary then does `import()`

> ES modules are resolved and cached as URLs.

Importing the same thing later should just be a cache hit or if not I've observed it to work fine

---

My comment explains the usecases for each, explains default `plugins` plays nicer with what other non-nixpkgs prettier users do, and states "(can be used in combination)"

Any further explanation would go in nixpkgs manual docs.
