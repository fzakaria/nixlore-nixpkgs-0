From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cppcodec, nitrokey-app: fix build failure with cmake 4
Date: Mon, 27 Oct 2025 09:02:57 +0000
Message-ID: <453359.rc2464877340@nixpkgs.nixlore.dev>
In-Reply-To: <453359.patch.649e76f77a6f@nixpkgs.nixlore.dev>
References: <453359@nixpkgs.nixlore.dev> <453359.patch.649e76f77a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453359#discussion_r2464877340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppcodec/package.nix b/pkgs/by-name/cp/cppcodec/package.nix
> @@ -16,6 +17,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Luckily, this has been fixed on master.
> +    (fetchpatch {
> +      name = "modernize-cmake.patch";
> +      url = "https://github.com/tplgy/cppcodec/commit/8019b8b580f8573c33c50372baec7039dfe5a8ce.patch";
> +      hash = "sha256-0MCx3nTsey4Qonx+lyexbcxut0qIHOJZbkJ9u23Zuv8=";
> +    })
> +  ];
> +

It's perhaps a bit annoying that this patch also updates the version of the project.  But given that the change is from 0.1 to 0.3 and we're on 0.2, it won't be a new breakage.
