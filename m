From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_433: fix for CMake 4
Date: Thu, 16 Oct 2025 19:51:54 +0000
Message-ID: <452562.rc2437298522@nixpkgs.nixlore.dev>
In-Reply-To: <452562.patch.542bee997f32@nixpkgs.nixlore.dev>
References: <452562@nixpkgs.nixlore.dev> <452562.patch.542bee997f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452562#discussion_r2437298522
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_433/package.nix b/pkgs/by-name/rt/rtl_433/package.nix
> @@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  postPatch = ''
> +    substituteInPlace ./CMakeLists.txt --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 2.6...3.10)"

```suggestion
    substituteInPlace ./CMakeLists.txt --replace-fail \
      "cmake_minimum_required(VERSION 2.6)" \
      "cmake_minimum_required(VERSION 2.6...3.10)"
```
