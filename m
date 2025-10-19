From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 07:08:50 +0000
Message-ID: <452435.rc2442797103@nixpkgs.nixlore.dev>
In-Reply-To: <452435.patch.e5cb53f64342@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev> <452435.patch.e5cb53f64342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#discussion_r2442797103
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -112,6 +112,21 @@ stdenv.mkDerivation (finalAttrs: {
>        -e 's,-Wno-unused-private-field,,g'
>      sed -i CMakeLists.txt \
>        -e 's,libprotobuf.a,protobuf,g'
> +
> +    # CMake 3.0.0 is deprecated and no longer supported by CMake > 4

Upstream did *some* cmake cleanup in https://github.com/clementine-player/Clementine/commit/fe3599cdd885bbab383514a9b670d8c53540a964, but did not actually bump the `cmake_minimum_required`, so an update won't fix and there is no commits to fetch.

https://github.com/clementine-player/Clementine/pull/7402 does technically exist, but the upstream CI failing across the board is concerning. It may still make sense to link it, but `substituteInPlace` really does seem like it is the best way.
