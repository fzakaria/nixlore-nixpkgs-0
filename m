From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openloco: modernize, add update script
Date: Thu, 08 Oct 2026 00:35:27 +0000
Message-ID: <571556.patch.81a8d2a87ee2@nixpkgs.nixlore.dev>
In-Reply-To: <571556@nixpkgs.nixlore.dev>
References: <571556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571556/commits/81a8d2a87ee2aadf4e1f380e64d4bf99f0fe7881
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openloco/package.nix | 91 +++++++++++++++++-----------
 pkgs/by-name/op/openloco/update.sh   | 62 +++++++++++++++++++
 2 files changed, 117 insertions(+), 36 deletions(-)
 create mode 100755 pkgs/by-name/op/openloco/update.sh

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index ca60c40bbd18..5df14f75700e 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -1,40 +1,31 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
   fetchurl,
-  sdl3,
+  fetchFromGitHub,
   cmake,
+  fmt_11,
   libpng,
+  libx11,
   libzip,
   openal,
   pkg-config,
+  sdl3,
+  versionCheckHook,
   yaml-cpp,
-  fmt_11,
-  libx11,
 }:
-let
-  sfl-src = fetchFromGitHub {
-    owner = "slavenf";
-    repo = "sfl-library";
-    tag = "2.2.0";
-    hash = "sha256-U1InclhSF3pte2AhKUVYBYOXZagksDMkUWgFn5ZB/tk=";
-  };
-
-  openloco-objects = fetchurl {
-    url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v0.1.12/objects.zip";
-    sha256 = "sha256-nmWWqqUrIpbPx3m746qwHQ+zfvYfyyPNDl/00rnoRso=";
-  };
 
-in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openloco";
   version = "26.09";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "OpenLoco";
     repo = "OpenLoco";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qAppsd/aznLs2HMfbGg+mKx6RwFeJCrYL7qxXc+UdWc=";
   };
 
@@ -42,26 +33,23 @@ stdenv.mkDerivation rec {
     # the upstream build process determines the version tag, branch
     # and commit hash from git; since we are not using a git checkout,
     # we patch it manually
-    sed -i '/#define OPENLOCO_NAME "OpenLoco"/a\
-    #define OPENLOCO_VERSION_TAG "${version}"\
-    #define OPENLOCO_BRANCH "master"\
-    #define OPENLOCO_COMMIT_SHA1_SHORT "ec72a7d"'\
-      src/Version/include/OpenLoco/Version.hpp
+    substituteInPlace src/Version/include/OpenLoco/Version.hpp \
+      --replace-fail '#define OPENLOCO_NAME "OpenLoco"' '#define OPENLOCO_NAME "OpenLoco"
+    #define OPENLOCO_VERSION_TAG "${finalAttrs.version}"
+    #define OPENLOCO_BRANCH "master"
+    #define OPENLOCO_COMMIT_SHA1_SHORT "${finalAttrs.passthru.commit}"'
 
     # prefetch sfl header sources
-    grep -q 'GIT_TAG \+${sfl-src.tag}' thirdparty/CMakeLists.txt
-    sed -i 's#GIT_REPOSITORY \+https://github.com/slavenf/sfl-library#SOURCE_DIR ${sfl-src}#' thirdparty/CMakeLists.txt
+    substituteInPlace thirdparty/CMakeLists.txt \
+      --replace-fail 'GIT_REPOSITORY      https://github.com/slavenf/sfl-library' \
+                     'SOURCE_DIR ${finalAttrs.passthru.sfl}' \
+      --replace-fail 'GIT_TAG             ${finalAttrs.passthru.sfl-version}' ""
 
     # prefetch openloco-objects
-    sed -i 's#URL \+${openloco-objects.url}#URL ${openloco-objects}#' CMakeLists.txt
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '${finalAttrs.passthru.objects.url}' '${finalAttrs.passthru.objects}'
   '';
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=null-dereference";
-
-  cmakeFlags = [
-    "-DOPENLOCO_BUILD_TESTS=NO"
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -77,12 +65,43 @@ stdenv.mkDerivation rec {
     libx11
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "OPENLOCO_BUILD_TESTS" false)
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=null-dereference";
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    commit = "ec72a7d";
+    objects-version = "0.1.12";
+    sfl-version = "2.2.0";
+
+    objects = fetchurl {
+      url = "https://github.com/OpenLoco/OpenGraphics/releases/download/v${finalAttrs.passthru.objects-version}/objects.zip";
+      hash = "sha256-nmWWqqUrIpbPx3m746qwHQ+zfvYfyyPNDl/00rnoRso=";
+    };
+    sfl = fetchFromGitHub {
+      owner = "slavenf";
+      repo = "sfl-library";
+      tag = finalAttrs.passthru.sfl-version;
+      hash = "sha256-U1InclhSF3pte2AhKUVYBYOXZagksDMkUWgFn5ZB/tk=";
+    };
+
+    updateScript = ./update.sh;
+  };
+
   meta = {
     description = "Open source re-implementation of Chris Sawyer's Locomotion";
-    homepage = "https://github.com/OpenLoco/OpenLoco";
+    homepage = "https://openloco.io/";
+    changelog = "https://github.com/OpenLoco/OpenLoco/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      icewind1991
+      keenanweaver
+    ];
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ icewind1991 ];
     mainProgram = "OpenLoco";
   };
-}
+})
diff --git a/pkgs/by-name/op/openloco/update.sh b/pkgs/by-name/op/openloco/update.sh
new file mode 100755
index 000000000000..62194bb7d3b9
--- /dev/null
+++ b/pkgs/by-name/op/openloco/update.sh
@@ -0,0 +1,62 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts jq ripgrep
+
+set -euo pipefail
+
+package="openloco"
+package_file="$(dirname "$0")/package.nix"
+
+gh_curl() {
+  curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "$@"
+}
+
+current_version="$(nix eval --raw -f . $package.version)"
+latest_version=$(gh_curl "https://api.github.com/repos/OpenLoco/OpenLoco/releases/latest" | jq -r '.tag_name | ltrimstr("v")')
+
+if [[ "$current_version" == "$latest_version" ]]; then
+  echo "$package is already up-to-date: $current_version"
+  exit 0
+fi
+
+echo "$package updating from $current_version to $latest_version"
+
+raw="https://raw.githubusercontent.com/OpenLoco/OpenLoco/refs/tags/v${latest_version}"
+
+echo "Getting new asset versions ..."
+
+objects_decl=$(gh_curl "$raw/CMakeLists.txt" | rg -A1 'OpenGraphics/releases/download')
+objects_version=$(echo "$objects_decl" | rg -oP '(?<=/download/v)[^/]+')
+objects_hex=$(echo "$objects_decl" | rg -oP 'URL_HASH\s+SHA256=\K[0-9a-f]+')
+objects_sri=$(nix hash convert --hash-algo sha256 --from base16 --to sri "$objects_hex")
+echo "objects version: $objects_version | sri: $objects_sri"
+
+sfl_version=$(gh_curl "$raw/thirdparty/CMakeLists.txt" | rg -A2 'slavenf/sfl-library' | rg -oP 'GIT_TAG\s+\K\S+')
+echo "sfl version: $sfl_version"
+
+commit=$(gh_curl "https://api.github.com/repos/OpenLoco/OpenLoco/commits/v${latest_version}" | jq -r '.sha[0:7]')
+echo "commit: $commit"
+
+current_commit="$(rg -oP 'commit\s*=\s*"\K[^"]+' "$package_file")"
+current_objects_version="$(rg -oP 'objects-version\s*=\s*"\K[^"]+' "$package_file")"
+current_objects_sri="$(rg -A2 'objects.zip' "$package_file" | rg -oP 'sha256-[^"]+')"
+current_sfl_version="$(rg -oP 'sfl-version\s*=\s*"\K[^"]+' "$package_file")"
+
+sed -i \
+  -e "s|commit = \"${current_commit}\"|commit = \"${commit}\"|" \
+  -e "s|objects-version = \"${current_objects_version}\"|objects-version = \"${objects_version}\"|" \
+  -e "s|${current_objects_sri}|${objects_sri}|" \
+  "$package_file"
+
+if [[ "$sfl_version" != "$current_sfl_version" ]]; then
+  sfl_nix32=$(nix-prefetch-url --unpack "https://github.com/slavenf/sfl-library/archive/refs/tags/${sfl_version}.tar.gz")
+  sfl_sri=$(nix hash convert --hash-algo sha256 --to sri "$sfl_nix32")
+  current_sfl_sri="$(rg -A4 'sfl-library' "$package_file" | rg -oP 'sha256-[^"]+')"
+  echo "sfl sri: $sfl_sri"
+  sed -i \
+    -e "s|sfl-version = \"${current_sfl_version}\"|sfl-version = \"${sfl_version}\"|" \
+    -e "s|${current_sfl_sri}|${sfl_sri}|" \
+    "$package_file"
+fi
+
+echo "Updating $package from $current_version to $latest_version ..."
+update-source-version "$package" "$latest_version"
