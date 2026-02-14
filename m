From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Sat, 14 Feb 2026 12:26:45 +0000
Message-ID: <445715.rc2807442663@nixpkgs.nixlore.dev>
In-Reply-To: <445715.rc2798719082@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.rc2798719082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2807442663
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -237,22 +245,34 @@ in
> [...]
> +          description = "Path to your SSL CA certificate.";
> +        };
> +
> +        useACMEHost = lib.mkOption {
> +          type = lib.types.nullOr lib.types.str;
> +          default = null;
> +          example = "mumble.example.com";
> +          description = "Use the ACME host directory name. The user Murmur is running on needs read-access to it.";

I've rephrased the description.
