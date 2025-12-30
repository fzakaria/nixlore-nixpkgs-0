From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.RBioFormats: fix build and revdeps properly
Date: Tue, 30 Dec 2025 21:16:15 +0000
Message-ID: <472944.rc2653914104@nixpkgs.nixlore.dev>
In-Reply-To: <472944.rc2651829035@nixpkgs.nixlore.dev>
References: <472944@nixpkgs.nixlore.dev> <472944.rc2651829035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472944#discussion_r2653914104
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1100,6 +1100,7 @@ let
>      blosc = [ pkgs.c-blosc ];
>      EHRmuse = [ pkgs.gsl.dev ];
>      island = [ pkgs.gsl.dev ];
> +    islify = [ pkgs.bftools ];

It's because R compiles the source into gzipped blobs, which means your reference to the bftools jar is not a plain string and can't be detected by nix when scanning for dependencies. I think it's best to manually add bftools to the `propagatedBuildInputs` of RBioFormats (and drop it from dependees).
