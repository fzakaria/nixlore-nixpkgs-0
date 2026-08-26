From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shiboken6-generator: add hook
Date: Wed, 26 Aug 2026 18:56:11 +0000
Message-ID: <556388.rc3865820304@nixpkgs.nixlore.dev>
In-Reply-To: <556388.patch.590b5e324ea3@nixpkgs.nixlore.dev>
References: <556388@nixpkgs.nixlore.dev> <556388.patch.590b5e324ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556388#discussion_r3865820304
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
> @@ -54,6 +56,12 @@ stdenv'.mkDerivation (finalAttrs: {
>      cp -r shiboken6_generator.egg-info $out/${python.sitePackages}/
>    '';
>  
> +  postFixup = ''

Unfamiliar with this binary — is it ever used outside of a build context? That is, will it break if run outside of stdenv (so the setup hook isn’t sourced and the environment variable is unset)?
