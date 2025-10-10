From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 14:41:58 +0000
Message-ID: <450547.rc2420602240@nixpkgs.nixlore.dev>
In-Reply-To: <450547.patch.61d87e1a3e5e@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev> <450547.patch.61d87e1a3e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#discussion_r2420602240
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
> @@ -70,22 +73,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    postPatch = ''
>      substituteInPlace third_party/fpattern/CMakeLists.txt \
>        --replace-fail "FetchContent_Populate" "#FetchContent_Populate" \
>        --replace-fail "\''${fpattern_SOURCE_DIR}" "${fpattern}/include"
> +
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "add_subdirectory(\"third_party/sdl2\")" "find_package(SDL2 REQUIRED)" \
> +      --replace-fail "add_subdirectory(\"third_party/zlib\")" "find_package(ZLIB REQUIRED)"

Looks like you can provide a flag "FALLOUT_VENDORED = false"
