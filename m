From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use systemd cache directory
Date: Sun, 01 Mar 2026 18:18:27 +0000
Message-ID: <474615.rc2869607751@nixpkgs.nixlore.dev>
In-Reply-To: <474615.rc2678891119@nixpkgs.nixlore.dev>
References: <474615@nixpkgs.nixlore.dev> <474615.rc2678891119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474615#discussion_r2869607751
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -1392,6 +1394,8 @@ in
>          TimeoutSec = cfg.settings.ShutdownWaitLength + 30; # Wait a bit longer than ShutdownWaitLength before actually timing out
>          Restart = "on-failure";
>          LimitNOFILE = 32768;
> +        CacheDirectory = lib.mkIf (cfg.settings.CacheDirectory == "/var/cache/tor") "tor";

fwiw we have precedent at e.g. https://github.com/NixOS/nixpkgs/blob/b60259a1c2d97c18e642b60e55d0f107e7d4f443/nixos/modules/services/web-servers/caddy/default.nix#L487-L488
