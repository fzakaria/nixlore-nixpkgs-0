From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Thu, 12 Feb 2026 12:48:13 +0000
Message-ID: <445715.rc2798715959@nixpkgs.nixlore.dev>
In-Reply-To: <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2798715959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -237,22 +245,34 @@ in
> [...]
> -        type = lib.types.nullOr lib.types.path;
> -        default = null;
> -        description = "Path to your SSL CA certificate.";
> +      tls = {
> +        certPath = lib.mkOption {
> +          type = lib.types.nullOr lib.types.path;
> +          default = if (cfg.tls.useACMEHost != null) then "${acmeHostDir}/cert.pem" else null;
> +          defaultText = lib.literalMD "If services.murmur.tls.useACMEHost is set, defaults to what's provided by ACME.";

```suggestion
          defaultText = lib.literalMD "If services.murmur.tls.useACMEHost is set, defaults to what's provided by the ACME module.";
```
