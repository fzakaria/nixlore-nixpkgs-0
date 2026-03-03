From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Tue, 03 Mar 2026 22:33:22 +0000
Message-ID: <445715.rc2880842092@nixpkgs.nixlore.dev>
In-Reply-To: <445715.rc2866121571@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.rc2866121571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2880842092
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -237,22 +245,41 @@ in
> [...]
> -        type = lib.types.nullOr lib.types.path;
> -        default = null;
> -        description = "Path to your SSL CA certificate.";
> +      tls = {
> +        certPath = lib.mkOption {
> +          type = lib.types.nullOr lib.types.path;
> +          default = if (cfg.tls.useACMEHost != null) then "${acmeHostDir}/cert.pem" else null;
> +          defaultText = lib.literalMD "If services.murmur.tls.useACMEHost is set, defaults to what's provided by the ACME module.";

The value in `default` is conditional on the `useACMEHost` option and so Nix required me to set `defaultText` on my own. Thank you for the suggestion, added it.
