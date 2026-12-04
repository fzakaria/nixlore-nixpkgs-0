From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: introduce accountKeyType option, change default keyType to ec384
Date: Fri, 04 Dec 2026 16:25:06 +0000
Message-ID: <597441.rc4802558348@nixpkgs.nixlore.dev>
In-Reply-To: <597441.rc4798681360@nixpkgs.nixlore.dev>
References: <597441@nixpkgs.nixlore.dev> <597441.rc4798681360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597441#discussion_r4802558348
X-GitHub-Login: leona-ya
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

While there is the safety belt in this unit that checks whether the account key actually exists (which should prevent the creation of arbitrary accounts by lego run), this also seems like a good idea. I changed it.
