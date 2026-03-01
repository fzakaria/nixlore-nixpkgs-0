From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augeas: fixed darwin builds
Date: Sun, 01 Mar 2026 01:11:34 +0000
Message-ID: <492596.rc2868105653@nixpkgs.nixlore.dev>
In-Reply-To: <492596.patch.1ce87c045c26@nixpkgs.nixlore.dev>
References: <492596@nixpkgs.nixlore.dev> <492596.patch.1ce87c045c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492596#discussion_r2868105653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/augeas/package.nix b/pkgs/by-name/au/augeas/package.nix
> @@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ./bootstrap --gnulib-srcdir=.gnulib
>    '';
>  
> +  configureFlags = lib.optional stdenv.buildPlatform.isDarwin [ "--disable-gnulib-tests" ];

```suggestion
  configureFlags = lib.optionals stdenv.buildPlatform.isDarwin [ "--disable-gnulib-tests" ];
```
