From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsnark: fix build with cmake4
Date: Sun, 26 Oct 2025 05:44:44 +0000
Message-ID: <454374.rc2463206542@nixpkgs.nixlore.dev>
In-Reply-To: <454374.rc2463141066@nixpkgs.nixlore.dev>
References: <454374@nixpkgs.nixlore.dev> <454374.rc2463141066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454374#discussion_r2463206542
X-GitHub-Login: iedame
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

Thank you! I forgot to condense a few of the initial ones I did, I guess. I made the changes and it should be all good now! Please take a look.
