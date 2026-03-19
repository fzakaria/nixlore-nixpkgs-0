From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ogre-next: add darwin support
Date: Thu, 19 Mar 2026 21:36:14 +0000
Message-ID: <501202.rc2962835997@nixpkgs.nixlore.dev>
In-Reply-To: <501202.patch.68101fd57b70@nixpkgs.nixlore.dev>
References: <501202@nixpkgs.nixlore.dev> <501202.patch.68101fd57b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501202#discussion_r2962835997
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
> @@ -73,18 +103,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  passthru.tests.pkg-config =
> +    runCommand "ogre-next-pkg-config-test"
> +      {
> +        nativeBuildInputs = [ pkg-config ];
> +        buildInputs = [ finalAttrs.finalPackage ];
> +      }
> +      ''
> +        pkg-config --modversion OGRE | grep "${finalAttrs.version}"

This package produces more `pkg-config` moudles: OGRE-Hlms, OGRE-MeshLodGenerator, and OGRE-Overlay. We should verify them as well.
