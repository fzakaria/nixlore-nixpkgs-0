From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.RBioFormats: fix build and revdeps properly
Date: Mon, 29 Dec 2025 22:27:28 +0000
Message-ID: <472944.rc2651875900@nixpkgs.nixlore.dev>
In-Reply-To: <472944.rc2651829035@nixpkgs.nixlore.dev>
References: <472944@nixpkgs.nixlore.dev> <472944.rc2651829035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472944#discussion_r2651875900
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1100,6 +1100,7 @@ let
>      blosc = [ pkgs.c-blosc ];
>      EHRmuse = [ pkgs.gsl.dev ];
>      island = [ pkgs.gsl.dev ];
> +    islify = [ pkgs.bftools ];

Good question. I thought it should be propagated, but it isn't. It must have something to do with the weird .onLoad function on RBioFormats, but I couldn't figure it out. If it's not added explicitly to the revdeps of RBioFormats, then they don't see the jar file during installation and they fail ( [1](https://hydra.vk3.wtf/log/q6gykg4hzi45p0dn7vamaxch3fbh8xl5-r-islify-1.2.0.drv), [2](https://hydra.vk3.wtf/log/amgy7mk68amkb4cxsdrk3b7j2rrm9zqp-r-SpatialOmicsOverlay-1.10.0.drv) ). When I added them, everything works as expected. For more details, see also my monolog on matrix channel Nov 12, 3:37 PM.
