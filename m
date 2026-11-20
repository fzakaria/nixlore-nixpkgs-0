From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: fix build with gcc16
Date: Fri, 20 Nov 2026 17:37:14 +0000
Message-ID: <590625.rc4645691574@nixpkgs.nixlore.dev>
In-Reply-To: <590625.rc4645037208@nixpkgs.nixlore.dev>
References: <590625@nixpkgs.nixlore.dev> <590625.rc4645037208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590625#discussion_r4645691574
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goxel/package.nix b/pkgs/by-name/go/goxel/package.nix
> @@ -32,6 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
>      libpng
>    ];
>  
> +  # Drop blanket -Werror, which breaks on new GCC warnings (Arch builds with werror=n too)
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail "mode=release" "mode=release werror=no"

Thank you for the review and sorry for the drive-by without fully understanding the problem. I will have a look at scons (which is new to me) and will update the PR.
