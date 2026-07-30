From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.licomp-oslc-handbook: fix darwin build
Date: Thu, 30 Jul 2026 10:06:31 +0000
Message-ID: <546728.rc3681815120@nixpkgs.nixlore.dev>
In-Reply-To: <546728.patch.596e02ac7975@nixpkgs.nixlore.dev>
References: <546728@nixpkgs.nixlore.dev> <546728.patch.596e02ac7975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546728#discussion_r3681815120
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/licomp-oslc-handbook/default.nix b/pkgs/development/python-modules/licomp-oslc-handbook/default.nix
> @@ -24,12 +25,11 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    hash = "sha256-cE3X7oT5Xg1W9lAMLJCYE6qRqrrXpVGLfBp18ynUYLE=";
> -    postFetch = ''
> -      # conflicts with `licenses` on Darwin, thus producing a different source
> -      # hash.
> -      mv $out/LICENSES $out/LICENSES_
> -    '';
> +    hash =
> +      if stdenv.hostPlatform.isDarwin then

I suggest to add some information about the reason of different hash on Darwin
