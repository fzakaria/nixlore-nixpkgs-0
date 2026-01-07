From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proteus: fix build with CMake 4
Date: Wed, 07 Jan 2026 01:46:09 +0000
Message-ID: <477538.rc2666801539@nixpkgs.nixlore.dev>
In-Reply-To: <477538.patch.b1456fed153c@nixpkgs.nixlore.dev>
References: <477538@nixpkgs.nixlore.dev> <477538.patch.b1456fed153c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477538#discussion_r2666801539
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
> @@ -44,6 +44,12 @@ stdenv.mkDerivation rec {
> [...]
>      libXrender
>    ];
> +
> +  cmakeFlags = [
> +    # Fix the build with CMake 4.
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +  ];
> +

```suggestion
  postPatch = ''
    substituteInPlace modules/libsamplerate/CMakeLists.txt \
      --replace-fail "cmake_minimum_required(VERSION 3.1..3.18)" "cmake_minimum_required(VERSION 3.18)"
    substituteInPlace modules/{json,RTNeural}/CMakeLists.txt \
      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.10)"
  '';

```
