From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cyrus_sasl: fix build on linux
Date: Thu, 06 Nov 2025 15:29:17 +0000
Message-ID: <447901.rc2499459257@nixpkgs.nixlore.dev>
In-Reply-To: <447901.patch.084eea0af9cf@nixpkgs.nixlore.dev>
References: <447901@nixpkgs.nixlore.dev> <447901.patch.084eea0af9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447901#discussion_r2499459257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
>      libxcrypt
>    ]
>    ++ lib.optional enableLdap openldap
> -  ++ lib.optional stdenv.hostPlatform.isLinux pam;
> +  ++ lib.optional (stdenv.hostPlatform.isLinux && (!stdenv.hostPlatform.isStatic)) pam;

Can we use lib.meta.availableOn instead?
