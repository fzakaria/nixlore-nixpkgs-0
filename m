From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:31:05 +0000
Message-ID: <543446.rc3612921727@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3612921727
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/with-plugins.nix b/pkgs/by-name/nu/nushell/with-plugins.nix
> @@ -0,0 +1,52 @@
> [...]
> +      derivation's `share/` must be discoverable via `XDG_DATA_DIRS` for nushell
> +      to find the vendor autoload file.
> +
> +      See https://www.nushell.sh/book/configuration.html for details on
> +      nushell's startup sequence and vendor autoload directories.
> +*/
> +let
> +  vendorAutoload = writeTextDir "share/nushell/vendor/autoload/99-nixpkgs-plugins.nu" ''

Do we have to duplicate this function times?
