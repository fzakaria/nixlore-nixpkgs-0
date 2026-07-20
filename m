From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:29:19 +0000
Message-ID: <543446.rc3612912677@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.197bd2c6a07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3612912677
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix b/pkgs/by-name/nu/nushell/plugins/test-with-plugins.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +let
> +  nuWithPlugins = nushell.withPlugins [
> +    nushellPlugins.formats
> +    nushellPlugins.query
> +  ];
> +in
> +runCommand "nushell-with-plugins-test" { } ''

This test also feels redundant, it just confirms that `symlinkJoin` works as documented, and doesn't gate against changes in nushell's behavior.

This test will pass even if nushell's plugin loading mechanisms change in the future, causing an automated bump to introduce breakage.

If you want to add a test that asserts `symlinkJoin` works, probably better to add it there.
