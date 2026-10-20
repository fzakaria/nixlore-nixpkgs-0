From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:48:46 +0000
Message-ID: <574069.rc4327049783@nixpkgs.nixlore.dev>
In-Reply-To: <574069.rc4326619421@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.rc4326619421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4327049783
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +      nginx.enable = lib.mkEnableOption "Nginx as reverse proxy for fluxer";
> +    };
> +  };
> +
> +  config = {
> +    systemd.targets."fluxer" = {
> +      enable = cfg.enable;
> +      wantedBy = [ "network-online.target" ];

Btw, please target `master` again! The bot's suggestion was wrong, even if the issue is real.
