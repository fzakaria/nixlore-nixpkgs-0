From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tailscale-serve: wait for backend readiness
Date: Tue, 01 Dec 2026 14:59:28 +0000
Message-ID: <546003.rc4756078193@nixpkgs.nixlore.dev>
In-Reply-To: <546003.patch.f80d015cc2ea@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev> <546003.patch.f80d015cc2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003#discussion_r4756078193
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
> @@ -122,15 +122,18 @@ in
>        }
>      ];
>  
> +    # The upstream oneshot has no timeout and can otherwise block boot indefinitely.
> +    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = lib.mkDefault "90s";

I don't think we should be changing this from this module. We could add this default in the tailscale.nix module
