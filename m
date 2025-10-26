From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcode: fix build with cmake4
Date: Sun, 26 Oct 2025 05:54:22 +0000
Message-ID: <454502.rc2463208745@nixpkgs.nixlore.dev>
In-Reply-To: <454502.rc2463141764@nixpkgs.nixlore.dev>
References: <454502@nixpkgs.nixlore.dev> <454502.rc2463141764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454502#discussion_r2463208745
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lolcode/package.nix b/pkgs/by-name/lo/lolcode/package.nix
> @@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [ readline ];
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
> +  '';
> +

Done, thank you for linking the patch!
