From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Wed, 18 Feb 2026 13:17:46 +0000
Message-ID: <445715.rc2822304845@nixpkgs.nixlore.dev>
In-Reply-To: <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2822304845
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -324,10 +343,16 @@ in
>        allowedUDPPorts = [ cfg.port ];
>      };
>  
> +    security.acme.certs."${cfg.tls.useACMEHost}".reloadServices = [ "murmur.service" ];

Just saw this. We should make this conditional on when useACMEHost is not null.
