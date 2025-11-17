From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flann, dartsim: fix build on darwin
Date: Mon, 17 Nov 2025 20:18:18 +0000
Message-ID: <462439.rc2535398543@nixpkgs.nixlore.dev>
In-Reply-To: <462439.rc2534230209@nixpkgs.nixlore.dev>
References: <462439@nixpkgs.nixlore.dev> <462439.rc2534230209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462439#discussion_r2535398543
X-GitHub-Login: sarahec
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

This patch breaks the build (on x86_64-linux at least):
```sh
┃        > Hunk #2 succeeded at 144 (offset -4 lines).
┃        > patching file cmake/flann.pc.in
┃        > substituteStream() in derivation flann-1.9.1: ERROR: pattern cmake_minimum_required\(VERSION\ 2.6\) doesn't match anything in file 'CMakeLists.txt'
```
