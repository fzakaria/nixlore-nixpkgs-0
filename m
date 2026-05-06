From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:31:12 +0000
Message-ID: <507477.rc3198122267@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198122267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,122 @@
> [...]
> +          ${pkgs.util-linux}/bin/mount -o remount,bind,ro /opt/windscribe
> +        '';
> +        ExecStart = "/opt/windscribe/helper";
> +        Restart = "on-failure";
> +      };
> +      # /run/wrappers/bin provides sudo, which the helper uses to drop
> +      # privileges when starting stunnel/wstunnel for Stealth and WStunnel protocols.
> +      environment.PATH = lib.mkForce (

use systemd.services.NAME.path instead
