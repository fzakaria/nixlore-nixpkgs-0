From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Thu, 13 Nov 2025 13:16:04 +0000
Message-ID: <458729.rc2523431439@nixpkgs.nixlore.dev>
In-Reply-To: <458729.patch.6600862e02d6@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev> <458729.patch.6600862e02d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#discussion_r2523431439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/video/default.nix b/pkgs/development/octave-modules/video/default.nix
> @@ -18,8 +20,20 @@ buildOctavePackage rec {
>      hash = "sha256-fn9LNfuS9dSStBfzBjRRkvP50JJ5K+Em02J9+cHqt6w=";
>    };
>  
> +  preBuild = ''
> +    pushd src

This likely does not work because sourceRoot is not set correctly. Also bootstrap and configure definitely belong into the configurePhase. Maybe we should just use autoreconfHook?
