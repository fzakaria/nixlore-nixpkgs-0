From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] funkwhale: init at 2.0.18; nixos/funkwhale: init module
Date: Fri, 03 Jul 2026 12:32:29 +0000
Message-ID: <512046.rc3519856887@nixpkgs.nixlore.dev>
In-Reply-To: <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
References: <512046@nixpkgs.nixlore.dev> <512046.patch.68692e0f3ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512046#discussion_r3519856887
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,559 @@
> [...]
> +      };
> +      groups.${group} = { };
> +    };
> +
> +    environment.systemPackages = [
> +      (pkgs.writeShellScriptBin "funkwhale-manage" ''
> +        if [[ ! "$USER" == "${user}" ]]; then
> +          echo "This has to be run with the \`${user}\` user. Ex: \`sudo -u ${user} funkwhale-manage\`"

I'd suggest simply calling sudo if needed. Plenty of other service manage scripts do this, e.g. [Paperless](https://github.com/NixOS/nixpkgs/blob/95ca1e203c0750115fd4a6f17d5a245dfe6b1edd/nixos/modules/services/misc/paperless.nix#L57) or [Nextcloud](https://github.com/NixOS/nixpkgs/blob/95ca1e203c0750115fd4a6f17d5a245dfe6b1edd/nixos/modules/services/web-apps/nextcloud.nix#L171).
