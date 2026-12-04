From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 10:39:10 +0000
Message-ID: <597441.rc4798681360@nixpkgs.nixlore.dev>
In-Reply-To: <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.patch.e1a9b2941216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4798681360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -459,11 +466,13 @@ let
> [...]
> +          "acme-account-${accountHash}.service"
>          ];
>          wants = [
>            "network-online.target"
>            "acme-setup.service"
>            "acme-${cert}.service"
> +          "acme-account-${accountHash}.service"
>          ];

Is adding the account in `Wants` not too weak? Will this not result in creation of an arbitrary account through `lego run`, if account creation in the account unit failed?
