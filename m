From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 05 Oct 2025 13:13:50 +0000
Message-ID: <438725.rc2404479818@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r2404479818
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,114 @@
> [...]
> +          '';
> +
> +          serviceConfig = {
> +            Type = "oneshot";
> +            Restart = "on-failure";
> +            RestartSec = 5;
> +          };
> +        };

Instead of using systemd paths to listen for changes, maybe you could just set `restartTriggers = [ cfg.environmentFile ];` on the main unit?
