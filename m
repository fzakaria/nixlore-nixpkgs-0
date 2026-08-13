From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Thu, 13 Aug 2026 07:44:39 +0000
Message-ID: <551820.rc3773388293@nixpkgs.nixlore.dev>
In-Reply-To: <551820.patch.8c7a9276d984@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.patch.8c7a9276d984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3773388293
X-GitHub-Login: l0b0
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

This reads like it would be confusing to a new user. They need to know which option to use, and why. If I'm reading this correctly, `plugins` entries _must_ also exist in `.prettierrc`. That's probably worth mentioning explicitly. And `plugins-always-on` seems like a confusing name. Maybe something like `extraPlugins` (non-package options are generally `lowerCamelCase`), since they are not mentioned in `.prettierrc`?
