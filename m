From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucene++: 3.0.9 -> 3.0.9-unstable-2026-01-25
Date: Sat, 21 Feb 2026 10:53:01 +0000
Message-ID: <489631.rc2836080448@nixpkgs.nixlore.dev>
In-Reply-To: <489631.rc2820881502@nixpkgs.nixlore.dev>
References: <489631@nixpkgs.nixlore.dev> <489631.rc2820881502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489631#discussion_r2836080448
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

I just tried it with `doCheck = true`, all tests passed, but it has been stuck for 10 minutes after this:
```console
lucene++> [----------] Global test environment tear-down
lucene++> [==========] 1472 tests from 201 test suites ran. (240859 ms total)
lucene++> [  PASSED  ] 1472 tests.
```
