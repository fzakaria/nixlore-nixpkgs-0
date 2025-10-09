From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.HsOpenSSL-x509-system: fix Mac runtime
Date: Thu, 09 Oct 2025 17:22:55 +0000
Message-ID: <450225.rc2417451734@nixpkgs.nixlore.dev>
In-Reply-To: <450225.patch.4debea0de966@nixpkgs.nixlore.dev>
References: <450225@nixpkgs.nixlore.dev> <450225.patch.4debea0de966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450225#discussion_r2417451734
X-GitHub-Login: wolfgangwalther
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

`--replace` is deprecated, we should do:

```suggestion
          substituteInPlace OpenSSL/X509/SystemStore/MacOSX.hs --replace-fail security /usr/bin/security
```
