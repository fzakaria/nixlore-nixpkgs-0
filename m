From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: fix double import cmake conflict
Date: Sat, 13 Dec 2025 12:45:30 +0000
Message-ID: <470427.rc2616288193@nixpkgs.nixlore.dev>
In-Reply-To: <470427.patch.a62b053a8bcd@nixpkgs.nixlore.dev>
References: <470427@nixpkgs.nixlore.dev> <470427.patch.a62b053a8bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470427#discussion_r2616288193
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
> @@ -66,12 +67,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # use upstream GoogleTest.cmake
>      # see https://github.com/ornladios/ADIOS2/issues/4659
> -    substituteInPlace cmake/GoogleTest.cmake \
> -      --replace-fail 'CMAKE_VERSION VERSION_LESS 4' 'TRUE'
> -  '';
> +    (fetchpatch {
> +      name = "googletest-cmake-fix.patch";
> +      url = "https://github.com/ornladios/ADIOS2/commit/20aab0f99d38dc4437b086edf6b44ecf4100ed76.patch";

```suggestion
      url = "https://github.com/ornladios/ADIOS2/commit/20aab0f99d38dc4437b086edf6b44ecf4100ed76.patch?full_index=1";
```
also recaculate the patch hash
