From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:56:12 +0000
Message-ID: <543446.rc3614072735@nixpkgs.nixlore.dev>
In-Reply-To: <543446.rc3612995536@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev> <543446.rc3612995536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#discussion_r3614072735
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +        Plugins are co-located with the `nu` binary and auto-registered via
> +        nushell's vendor autoload on the first *interactive* launch.
> +        See https://www.nushell.sh/book/configuration.html#detailed-configuration-startup-process.
> +      '';
> +    };
> +
> +    shellAliases = lib.mkOption {

I think it's fine to just remove those options and leave the documentation to the nushell docs. It's quite unlikely people will want to modify the autoloads at the end of the day, and if they do, they're probably competent enough to look at your module code and figure it out.
