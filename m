From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcode: fix build with cmake4
Date: Sun, 26 Oct 2025 00:42:38 +0000
Message-ID: <454502.rc2463141764@nixpkgs.nixlore.dev>
In-Reply-To: <454502.patch.0f4e226176b3@nixpkgs.nixlore.dev>
References: <454502@nixpkgs.nixlore.dev> <454502.patch.0f4e226176b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454502#discussion_r2463141764
X-GitHub-Login: Sigmanificient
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

Can you apply this commit as a patch instead? https://github.com/justinmeza/lci/commit/42ac17a22ddce737664b39a50442e6623a7e51a2 bump to cmake 3.31
