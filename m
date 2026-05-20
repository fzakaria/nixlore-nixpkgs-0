From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fixed to support darwin
Date: Wed, 20 May 2026 06:44:40 +0000
Message-ID: <521756.rc3271748889@nixpkgs.nixlore.dev>
In-Reply-To: <521756.rc3269461300@nixpkgs.nixlore.dev>
References: <521756@nixpkgs.nixlore.dev> <521756.rc3269461300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521756#discussion_r3271748889
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -122,9 +134,10 @@ rustPlatform.buildRustPackage {
>      homepage = "https://www.veloren.net";
>      license = lib.licenses.gpl3Only;
>      mainProgram = "veloren-voxygen";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.all;

It makes sense if the platform is at least meant to be supported by upstream (e.g. a linux driver will never work on non-linux, so it should be `platforms.linux`). windows is [supposedly](https://github.com/veloren/veloren/commit/4b5bdaf9bbe496fdd0a1a082a45bfc7ddbb3bc9a) supported, so I guess it's ok.
