From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Sat, 28 Nov 2026 09:10:35 +0000
Message-ID: <587339.rc4726338908@nixpkgs.nixlore.dev>
In-Reply-To: <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.patch.acace54ee944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4726338908
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/webhook.nix b/nixos/tests/webhook.nix
> @@ -37,6 +39,38 @@ in
>            };
>            environment.WEBHOOK_MESSAGE = "Templates are working!";
>          };
> +
> +        networking.firewall.allowedTCPPorts = [ internalPort ];
> +      };
> +
> +    # test unix sockets behind nginx

This doesn't fit with it using Caddy below.
