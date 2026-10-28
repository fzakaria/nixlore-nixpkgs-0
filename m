From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 17:13:24 +0000
Message-ID: <565635.rc4403740661@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4403740661
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
> @@ -66,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    env = {
> -    inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
> +    # These control the architectures we're building for in make.bash
> +    inherit (stdenv.hostPlatform.go) GOOS GOARCH GOARM;

correct
