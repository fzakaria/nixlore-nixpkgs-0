From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:35:19 +0000
Message-ID: <543446.rc3612943118@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3612943118
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/with-plugins.nix b/pkgs/by-name/nu/nushell/with-plugins.nix
> @@ -0,0 +1,52 @@
> [...]
> +      let name = $plugin | path basename | str replace "nu_plugin_" ""
> +      if (plugin list | where name == $name | is-empty) {
> +        plugin add $plugin
> +      }
> +    }
> +  '';
> +in
> +symlinkJoin {

I think adding plugin support to `pkgs.writers.nushell` makes more sense.

If you're going to provide this, though, for this use case using the `--plugins` arg with `makeBinaryWrapper` would be better IMO, since that doesn't require runtime scripting.
