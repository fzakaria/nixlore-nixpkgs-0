From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 20:02:25 +0000
Message-ID: <509610.rc3295227502@nixpkgs.nixlore.dev>
In-Reply-To: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295227502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +      mode = "444";
> +    };
> +
> +    systemd.services.autokuma = {
> +      description = "Autokuma";
> +      after = [ "network.target" ] ++ lib.optionals cfg.localUptimeKuma [ "uptime-kuma.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment.XDG_CONFIG_HOME = "/etc"; # set for systemd ConfigurationDirectory to work

I don't think setting this is a good idea. /etc should not be polluted with random dotfiles from programs started under this user.
