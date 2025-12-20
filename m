From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Sat, 20 Dec 2025 05:09:33 +0000
Message-ID: <471670.rc2636790835@nixpkgs.nixlore.dev>
In-Reply-To: <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev> <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#discussion_r2636790835
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -449,9 +449,35 @@ in
>            EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
>  
>            # TODO: attempt to upstream these options
> +          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
> +          MemoryDenyWriteExecute = true;
> +          LockPersonality = true;

I also have `PrivateTmp = "disconnected";` in my config. Might be worth adding.
