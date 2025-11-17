From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flann, dartsim: fix build on darwin
Date: Mon, 17 Nov 2025 14:11:42 +0000
Message-ID: <462439.rc2534230209@nixpkgs.nixlore.dev>
In-Reply-To: <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
References: <462439@nixpkgs.nixlore.dev> <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462439#discussion_r2534230209
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
> @@ -54,6 +54,12 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  # ref. https://github.com/flann-lib/flann/pull/526 not merged yet
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.5)"

Wait, why is this 3.5?
