From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsnark: fix build with cmake4
Date: Sun, 26 Oct 2025 00:39:51 +0000
Message-ID: <454374.rc2463141066@nixpkgs.nixlore.dev>
In-Reply-To: <454374.patch.e46241b93341@nixpkgs.nixlore.dev>
References: <454374@nixpkgs.nixlore.dev> <454374.patch.e46241b93341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454374#discussion_r2463141066
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsnark/package.nix b/pkgs/by-name/li/libsnark/package.nix
> @@ -41,6 +41,21 @@ stdenv.mkDerivation {
> [...]
> +      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
> +    substituteInPlace depends/gtest/googletest/CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
> +    substituteInPlace depends/libff/CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
> +    substituteInPlace depends/libfqfft/CMakeLists.txt \
> +      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace {,depends/{libff,libfqfft}/}CMakeLists.txt \
      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)""cmake_minimum_required(VERSION 3.10)"
    substituteInPlace depends/gtest/{,googlemock,googletest}CMakeLists.txt \
      --replace-fail "cmake_minimum_required(VERSION 2.6.4)" "cmake_minimum_required(VERSION 3.10)"
  '';
```
Would this work?
