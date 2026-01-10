From: "cardboardcpu" <cardboardcpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use systemd cache directory
Date: Sat, 10 Jan 2026 18:44:38 +0000
Message-ID: <474615.rc2678891119@nixpkgs.nixlore.dev>
In-Reply-To: <474615.patch.1b689fe57e80@nixpkgs.nixlore.dev>
References: <474615@nixpkgs.nixlore.dev> <474615.patch.1b689fe57e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474615#discussion_r2678891119
X-GitHub-Login: cardboardcpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -1392,6 +1394,8 @@ in
>          TimeoutSec = cfg.settings.ShutdownWaitLength + 30; # Wait a bit longer than ShutdownWaitLength before actually timing out
>          Restart = "on-failure";
>          LimitNOFILE = 32768;
> +        CacheDirectory = lib.mkIf (cfg.settings.CacheDirectory == "/var/cache/tor") "tor";

I don't know if this should be handled like this. _Ideally_, upstream would be using both better defaults and directory conventions...

Maybe adding it opportunistically is better than nothing tho.
