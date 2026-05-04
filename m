From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 13:21:32 +0000
Message-ID: <515904.rc3181823207@nixpkgs.nixlore.dev>
In-Reply-To: <515904.patch.79d83d9b68d5@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.patch.79d83d9b68d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3181823207
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +      };
> +
> +    };
> +
> +    # Open ports on firewall.
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.router.enable [ 9040 ];
> +
> +    networking.firewall.allowedUDPPorts = lib.mkIf cfg.router.enable [ 9053 ];

Should these ports be single-source-of-truth? Should they be configurable?
