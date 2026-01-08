From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyrus_sasl: add support for MySQL with `auxprop_plugin: sql`
Date: Thu, 08 Jan 2026 07:45:58 +0000
Message-ID: <462806.rc2671256319@nixpkgs.nixlore.dev>
In-Reply-To: <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev> <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806#discussion_r2671256319
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -78,11 +81,20 @@ stdenv.mkDerivation rec {
>      "--enable-shared"
>    ]
>    ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
> +  ++ lib.optional enableMySQL [

```suggestion
  ++ lib.optionals enableMySQL [
```
