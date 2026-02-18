From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucene++: 3.0.9 -> 3.0.9-unstable-2026-01-25
Date: Wed, 18 Feb 2026 08:03:03 +0000
Message-ID: <489631.rc2820881502@nixpkgs.nixlore.dev>
In-Reply-To: <489631.patch.556946c614d4@nixpkgs.nixlore.dev>
References: <489631@nixpkgs.nixlore.dev> <489631.patch.556946c614d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489631#discussion_r2820881502
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucenepp/package.nix b/pkgs/by-name/lu/lucenepp/package.nix
> @@ -32,38 +31,7 @@ stdenv.mkDerivation rec {
> [...]
> -    substituteInPlace src/test/CMakeLists.txt \
> -      --replace-fail "add_subdirectory(gtest)" ""
> -    substituteInPlace CMakeLists.txt \
> -      --replace-fail "set(CMAKE_CXX_STANDARD 11)" "set(CMAKE_CXX_STANDARD 14)"
> -  '';
> -
> -  # FIXME: Stuck for several hours after passing 1472 tests
> +  # FIXME: 7 tests fail, https://github.com/luceneplusplus/LucenePlusPlus/issues/212

Can we exclude those 7 tests instead? If so, does it finish or it's still stuck for several hours? If it's the latter, we should keep that in the current comment.
