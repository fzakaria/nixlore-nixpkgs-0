From: "emilyalbini" <emilyalbini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Tue, 30 Dec 2025 16:14:45 +0000
Message-ID: <471670.rc2653330470@nixpkgs.nixlore.dev>
In-Reply-To: <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev> <471670.patch.120ad0d54598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#discussion_r2653330470
X-GitHub-Login: emilyalbini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -449,9 +449,35 @@ in
>            EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
>  
>            # TODO: attempt to upstream these options
> +          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];

Removing `CAP_NET_ADMIN` caused this log message to appear at startup:

> Failed to sufficiently increase receive buffer size (was: 208 kiB, wanted: 7168 kiB, got: 4882 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.

Removing that capability is still worth it IMO, in my config I configured the correct buffer sizes separately:

```nix
boot.kernel.sysctl = {
  "net.core.rmem_max" = 7500000; # 7.5MiB
  "net.core.wmem_max" = 7500000; # 7.5MiB
};
```
