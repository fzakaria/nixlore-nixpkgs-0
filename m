From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Thu, 13 Aug 2026 08:44:18 +0000
Message-ID: <551820.rc3773781770@nixpkgs.nixlore.dev>
In-Reply-To: <551820.rc3773388293@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.rc3773388293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3773781770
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

the way 99.99% of people use prettier is to request/load plugins by requiring them in the `.prettierrc`. This ensures that everyone using prettier on the project gets a consistent experience.
It generally doesn't make sense to in prettier config set specific files to use a specific parser from a plugin but not at the same time in that same config also enforce the loading of that plugin.

https://www.npmjs.com/search?page=0&q=prettier-plugin

[prettier-plugin-tailwindcss](https://www.npmjs.com/package/prettier-plugin-tailwindcss) is the most downloaded plugin on that search
Here's it appearing in repos
https://sourcegraph.com/search?q=context:global+file:.*/.*prettierrc.*+content:prettier-plugin-tailwindcss+fork:false+archived:false+type:file+&patternType=regexp&sm=0
https://github.com/user-attachments/assets/42edb619-9e00-4256-8666-1cdf96032ec1
https://github.com/user-attachments/assets/1dd8ed6a-7442-4e2b-8b56-aa23596cb909

There will be very few cases of people explicitly loading plugins by hand with the `--plugin` flag. It's almost always that they grab prettier and prettier plugins via their `package.json` and they load them via config.
And even in the very rare case they do use `--plugin` it's almost always by name e.g. `--plugin=prettier-plugin-tailwindcss` (https://github.com/solectrus/solectrus/blob/8846f481fc39fffaf3e25520f25b4c667588774a/package.json#L6) which **does** work with this change to `plugins` and **does not** work with the original approach now moved to `plugins-always-on` because it's off absolute path.
This change allows users who get prettier from nixpkgs to also collaborate with those projects if they want both prettier and the plugins from nixpkgs. Before hand they'd just get crashes as outlined in the linked issue.

I've left the always enabled `--plugin=/nix/store/exact/path/file.js` wrapping there as a backup or for easier migration if someone does intentionally use the feature and require/prefer this method.
(Personally I'd have removed it which could also help reduce confusion.)

`plugins` provides plugins so that prettier can load them as needed
`plugins-always-on` provides plugins and forces them to be loaded and "always on"

I don't think `extraPlugins`  is any less confusing, it's much less clear in what it's for, "what's the difference between normal plugins and extra plugins?"
What about: `pluginsAlwaysOn`, `pluginsForcedEnabled`, `pluginsAlwaysLoaded`, `pluginsForceLoaded`?

We can adjust the comments and or provide some docs in the nixpkgs manual but I don't think the name itself is particularly confusing or changing it will particularly solve the problem.
