From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Tue, 23 Jun 2026 01:31:41 +0000
Message-ID: <523484.rc3456441567@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3456441567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -559,9 +513,11 @@ let
> [...]
>          writeShellScript "authentik-api-go-vendor-hook" ''
>            authentikApiGoVendorHook() {
> -            chmod -R +w vendor/goauthentik.io/api
> -            rm -rf vendor/goauthentik.io/api/v3
> -            cp -r ${client-go} vendor/goauthentik.io/api/v3
> +            chmod -R +w packages/client-go
> +            rm -rf packages/client-go
> +            cp -r ${client-go} packages/client-go

Does it suffice to copy `lib.getExe client-go`?
Otherwise, why not remove this stuff in the client's installPhase?
