From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpoll: fix build with cmake4
Date: Sun, 26 Oct 2025 06:11:22 +0000
Message-ID: <454571.rc2463212820@nixpkgs.nixlore.dev>
In-Reply-To: <454571.rc2463145416@nixpkgs.nixlore.dev>
References: <454571@nixpkgs.nixlore.dev> <454571.rc2463145416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454571#discussion_r2463212820
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbpoll/package.nix b/pkgs/by-name/mb/mbpoll/package.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.9)" "cmake_minimum_required(VERSION 3.10)"
> +  '';

Done, thank you for linking the patch! I will look into filing a PR to upstream.
