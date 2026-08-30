From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Sun, 30 Aug 2026 21:21:55 +0000
Message-ID: <539076.rc3890568774@nixpkgs.nixlore.dev>
In-Reply-To: <539076.rc3890034469@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev> <539076.rc3890034469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#discussion_r3890568774
X-GitHub-Login: geri1701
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

`dnsPropagationCheck = false` disables lego's propagation check as a whole. 
In lego 5, `--dns.propagation.wait 0s` does that, while `--dns.propagation.disable-ans` only disables the authoritative nameserver check and leaves recursive propagation checking enabled.
