From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 08:28:37 +0000
Message-ID: <543446.rc3612908915@nixpkgs.nixlore.dev>
In-Reply-To: <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.patch.885c272a438a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3612908915
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nushell.nix b/nixos/tests/nushell.nix
> @@ -0,0 +1,43 @@
> [...]
> +        plugins = [ pkgs.nushellPlugins.formats ];
> +        shellAliases = {
> +          ll = "ls -l";
> +        };
> +      };
> +    };
> +
> +  testScript = ''

This test is useless, it's testing other modules and then doesn't confirm the autoloads or plugin loading actually work, but force-loads stuff on the CLI.

Even if it were more useful, do we want to add a system test for this small feature? I thought that this was discouraged because the test suite is starting to be significant build overhead.
