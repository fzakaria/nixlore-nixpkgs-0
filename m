From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 10 Sep 2026 03:04:21 +0000
Message-ID: <539076.rc3975076372@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3890034469@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3890034469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3975076372
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -254,7 +254,10 @@ let
>                "--dns"
>                data.dnsProvider
>              ]
> -            ++ lib.optionals (!data.dnsPropagationCheck) [ "--dns.propagation-disable-ans" ]
> +            ++ lib.optionals (!data.dnsPropagationCheck) [
> +              "--dns.propagation.wait"
> +              "0s"
> +            ]

Indeed. This change currently is working correctly as is.
