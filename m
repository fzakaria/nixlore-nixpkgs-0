From: "chpohl" <chpohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redisearch: int at 8.8.0
Date: Tue, 02 Jun 2026 09:05:40 +0000
Message-ID: <526088.rc3339986070@nixpkgs.nixlore.dev>
In-Reply-To: <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
References: <526088@nixpkgs.nixlore.dev> <526088.patch.84b882e0c0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526088#discussion_r3339986070
X-GitHub-Login: chpohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redisearch/external-libs.patch b/pkgs/by-name/re/redisearch/external-libs.patch

The `find_package` approach requires all dependencies to be installed with proper cmake config files and exact version compatibility. An alternative that's more resilient to version drift is using CMake's built-in `FETCHCONTENT_SOURCE_DIR_*` variables with `FETCHCONTENT_FULLY_DISCONNECTED=ON`:
```
cmakeArgs = lib.concatStringsSep " " [
  "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
  "-DCMAKE_SKIP_INSTALL_RULES=ON"
  "-DFETCHCONTENT_SOURCE_DIR_EVE=${eveSource}"
  "-DFETCHCONTENT_SOURCE_DIR_FMT=${fmtSource}"
  "-DFETCHCONTENT_SOURCE_DIR_ROBINMAP=${robinMapSource}"
  "-DFETCHCONTENT_SOURCE_DIR_SPDLOG=${spdlogSource}"
  "-DFETCHCONTENT_SOURCE_DIR_TOMLPLUSPLUS=${tomlplusplusSource}"
  "-DFETCHCONTENT_SOURCE_DIR_CPU_FEATURES=${cpuFeaturesSource}"
];
```
This:
- Requires zero patches to the SVS cmake files (svs-external-libs.patch can be dropped entirely)
- Pins exact versions that match upstream expectations (fmt 12.1.0, spdlog 1.15.3, tomlplusplus 3.3.0)
- Uses a standard CMake mechanism (FETCHCONTENT_SOURCE_DIR is documented for exactly this purpose)
- Avoids breakage when nixpkgs updates fmt/spdlog/tomlplusplus to newer versions

The `CMAKE_ARGS` env var must be explicitly exported since `__structuredAttrs = true` doesn't auto-export:
```
preBuild = ''
  export CMAKE_ARGS="${cmakeArgs}"
'';
```

And `CMAKE_SKIP_INSTALL_RULES=ON` is needed because `FETCHCONTENT_SOURCE_DIR` skips `PATCH_COMMAND`, so the `tomlplusplus` install targets reference an incomplete export set without it.
