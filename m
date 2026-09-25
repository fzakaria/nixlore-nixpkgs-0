From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Fri, 25 Sep 2026 16:40:21 +0000
Message-ID: <554009.rc4106633231@nixpkgs.nixlore.dev>
In-Reply-To: <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.patch.99f8b143d688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r4106633231
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,61 @@
> [...]
> +      VLC_PLUGIN_PATH = pkgs.symlinkJoin {
> +        name = "custom-vlc-plugins";
> +        paths = cfg.plugins;
> +      };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.chromecast.openFirewall [
> +      8010

Maybe add a comment specifying where this port number comes from
