From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Mon, 02 Mar 2026 22:19:39 +0000
Message-ID: <445715.rc2874953717@nixpkgs.nixlore.dev>
In-Reply-To: <445715.rc2866091287@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.rc2866091287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2874953717
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -237,22 +245,41 @@ in
> [...]
> -      };
> -
> -      sslCa = lib.mkOption {
> -        type = lib.types.nullOr lib.types.path;
> -        default = null;
> -        description = "Path to your SSL CA certificate.";
> +      tls = {
> +        certPath = lib.mkOption {

It might not be clear from just reading the code. So I rather would like to keep it. Thanks for the suggestion though :)
