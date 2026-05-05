From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: fix build with gcc15
Date: Tue, 05 May 2026 21:58:35 +0000
Message-ID: <510807.rc3191826152@nixpkgs.nixlore.dev>
In-Reply-To: <510807.rc3130245289@nixpkgs.nixlore.dev>
References: <510807@nixpkgs.nixlore.dev> <510807.rc3130245289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510807#discussion_r3191826152
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -20,6 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.com/lely_industries/lely-core/-/commit/6ed995fa86d828957b636a11470f150830d877ec.patch";
> +      hash = "sha256-Q4Sza0hs0EE4EZ0nbYAs+/qO2uWKGveZ0+Tgx8xvmEs=";
> +    })
> +  ];
> +

Could you kindly share why you think applying a upstream commit as patch is a bad idea?
This package has been broken for several months and release-26.05 is imminent.
Looking at the commits since last upstream release they are mostly compiler fixes so I think it's better to fetch the specific commit for us instead of updating to the last commit (unless upstream make a release, of course).
