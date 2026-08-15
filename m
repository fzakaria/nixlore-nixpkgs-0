From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: adjust method of loading prettier plugins
Date: Sat, 15 Aug 2026 10:11:14 +0000
Message-ID: <551820.rc3789157704@nixpkgs.nixlore.dev>
In-Reply-To: <551820.rc3773388293@nixpkgs.nixlore.dev>
References: <551820@nixpkgs.nixlore.dev> <551820.rc3773388293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551820#discussion_r3789157704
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

I'm not trying to argue for the removal of the "always on" plugin feature, I'm just saying having any kind of `X` and `X-with-suffix` pair of options is going to be confusing to a new user. Are they additive? If not, which one takes precedence? The comments should be explicit about this, and the options should have clear names, even if that means renaming the existing option.
