From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.HsOpenSSL-x509-system: fix Mac runtime
Date: Fri, 10 Oct 2025 11:18:42 +0000
Message-ID: <450225.rc2419529768@nixpkgs.nixlore.dev>
In-Reply-To: <450225.rc2417451734@nixpkgs.nixlore.dev>
References: <450225@nixpkgs.nixlore.dev> <450225.rc2417451734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450225#discussion_r2419529768
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -108,6 +108,15 @@ self: super:
>          + (drv.postPatch or "");
>        }
>      ) super.crypton-x509-system;
> +    HsOpenSSL-x509-system = overrideCabal (
> +      drv:
> +      lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
> +        postPatch = ''
> +          substituteInPlace OpenSSL/X509/SystemStore/MacOSX.hs --replace security /usr/bin/security

Gotcha. There are a number more `--replace` calls in this file (and no `--replace-fail`s): shall I go ahead and replace (heh) them all?
