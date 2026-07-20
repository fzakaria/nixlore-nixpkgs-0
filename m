From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:58:59 +0000
Message-ID: <543446.rc3614088305@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3612943118@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3612943118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614088305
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

I've been carrying code to do that downstream for a while now, if you're curious: https://github.com/TLATER/dotfiles/blob/d23257e917ec9e6d4bda792437d58437724dc32e/lib/builders.nix#L65-L87

But that said, I think improving that function can be done in a different patch. Perhaps by yours truly, would mean I can stop carrying that downstream...
