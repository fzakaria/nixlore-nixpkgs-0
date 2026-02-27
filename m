From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/murmur: Rework TLS settings and simplify use of ACME certificates
Date: Fri, 27 Feb 2026 20:32:25 +0000
Message-ID: <445715.rc2866091287@nixpkgs.nixlore.dev>
In-Reply-To: <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
References: <445715@nixpkgs.nixlore.dev> <445715.patch.309bf1db8096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445715#discussion_r2866091287
X-GitHub-Login: Atemu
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

Nit: redundant/superflous. It doesn't make sense to pass anything but a path here and the type makes it clear too.

```suggestion
        cert = lib.mkOption {
```
