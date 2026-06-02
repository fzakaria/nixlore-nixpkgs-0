From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:13:26 +0000
Message-ID: <526088.r4408183972@nixpkgs.nixlore.dev>
In-Reply-To: <526088@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#pullrequestreview-4408183972
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very nice that you did the work to port this to nix and it would be really helpful to have it. However, I am not a big fan of the patch files, as they add extra surface to maintain. Fetching the source and providing the location via the `FETCHCONTENT_SOURCE_DIR_*` cmake args would make all the patch files obsolete and reduce the LoC drastically. I also attach for your convenience my local version that I used for testing that approach:
```
{
  applyPatches,
  boost,
  cargo,
  cmake,
  cpu_features,
  eve,
  fetchFromGitHub,
  lib,
  libxcrypt,
  openssl,
  robin-map,
  rustPlatform,
  stdenv,
  tomlplusplus,
}:

let
  redisearchSrc = fetchFromGitHub {
    owner = "RediSearch";
    repo = "RediSearch";
    tag = "v8.8.0";
    fetchSubmodules = true;
    hash = "sha256-3dsfhh/ypT6AtnyIVyZ8sUZF0waUYnk9t6AFc4bwd+g=";
    leaveDotGit = true;
    postFetch = ''
      rm -rf $out/.git
    '';
  };

  # Pre-fetched sources for FetchContent overrides. CMake's FETCHCONTENT_SOURCE_DIR_*
  # mechanism lets us provide local source trees instead of downloading at build time.
  eveSource = eve.src;

  # Pinned to 12.1.0 as required by SVS's cmake/fmt.cmake. Not using fmt.src
  # from nixpkgs because the caller may have an older nixpkgs with fmt < 11.
  fmtSource = fetchFromGitHub {
    owner = "fmtlib";
    repo = "fmt";
    tag = "12.1.0";
    hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
  };

  robinMapSource = fetchFromGitHub {
    owner = "Tessil";
    repo = "robin-map";
    tag = "v1.4.0";
    hash = "sha256-Hkgxiq2i0TuqMK/bI5OMOn3LkmSE40NimDjK1FBZpsA=";
  };

  spdlogSource = fetchFromGitHub {
    owner = "gabime";
    repo = "spdlog";
    tag = "v1.15.3";
    hash = "sha256-0rOR9G2Y4Z4OBZtUHxID0s1aXN9ejodHrurlVCA0pIo=";
  };

  # tomlplusplus v3.3.0 with the SVS vendor patch applied. SVS's build system
  # normally applies this via PATCH_COMMAND in FetchContent, but
  # FETCHCONTENT_SOURCE_DIR skips PATCH_COMMAND, so we apply the vendor's
  # own patch (shipped in the RediSearch source tree) here.
  tomlplusplusSource = applyPatches {
    src = fetchFromGitHub {
      owner = "marzer";
      repo = "tomlplusplus";
      tag = "v3.3.0";
      hash = "sha256-INX8TOEumz4B5coSxhiV7opc3rYJuQXT2k1BJ3Aje1M=";
    };
    patches = [
      "${redisearchSrc}/deps/VectorSimilarity/deps/ScalableVectorSearch/cmake/patches/tomlplusplus_v330.patch"
    ];
  };

  cpuFeaturesSource = cpu_features.src;

  cmakeArgs = lib.concatStringsSep " " [
    "-DBOOST_DIR=${lib.getDev boost}/include"
    "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
    "-DCMAKE_SKIP_INSTALL_RULES=ON"
    "-DFETCHCONTENT_SOURCE_DIR_EVE=${eveSource}"
    "-DFETCHCONTENT_SOURCE_DIR_FMT=${fmtSource}"
    "-DFETCHCONTENT_SOURCE_DIR_ROBINMAP=${robinMapSource}"
    "-DFETCHCONTENT_SOURCE_DIR_SPDLOG=${spdlogSource}"
    "-DFETCHCONTENT_SOURCE_DIR_TOMLPLUSPLUS=${tomlplusplusSource}"
    "-DFETCHCONTENT_SOURCE_DIR_CPU_FEATURES=${cpuFeaturesSource}"
  ];
in
stdenv.mkDerivation (finalAttrs: {
  pname = "redisearch";
  version = "8.8.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = redisearchSrc;

  cargoRoot = "src/redisearch_rs";
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) cargoRoot src;
    hash = "sha256-YnlIOHRRBSan6uPVR9oYs9epRSLWKDXsKl0GmMWsc2s=";
  };

  makeFlags = [
    "IGNORE_MISSING_DEPS=1"
  ];

  dontUseCmakeConfigure = true;

  # RediSearch needs a `.git` file to find the git root.
  postPatch = ''
    touch .git
    patchShebangs build.sh
  '';

  # Export CMAKE_ARGS so the RediSearch Makefile passes them to cmake.
  # structuredAttrs doesn't auto-export derivation attributes as env vars.
  preBuild = ''
    export CMAKE_ARGS="${cmakeArgs}"
  '';

  nativeBuildInputs = [
    cargo
    cmake
    rustPlatform.bindgenHook
    rustPlatform.cargoSetupHook
  ];

  buildInputs = [
    boost
    libxcrypt
    openssl
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib
    cp bin/*/*/*.so $out/lib

    runHook postInstall
  '';

  meta = {
    description = "Query and indexing engine for Redis";
    license = lib.licenses.agpl3Only;
    platforms = lib.platforms.all;
  };
})
```
