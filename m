From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coolprop: init at 8.1.0
Date: Mon, 14 Sep 2026 09:08:26 +0000
Message-ID: <563143.patch.818bffde8ed2@nixpkgs.nixlore.dev>
In-Reply-To: <563143@nixpkgs.nixlore.dev>
References: <563143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563143/commits/818bffde8ed2c03ea55ed90eff2c5211d027a0f3
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: antigravity-cli (Gemini 4 Neon)
---
 pkgs/by-name/co/coolprop/package.nix | 133 +++++++++++++++++++++++++++
 pkgs/by-name/co/coolprop/update.sh   |  81 ++++++++++++++++
 2 files changed, 214 insertions(+)
 create mode 100644 pkgs/by-name/co/coolprop/package.nix
 create mode 100755 pkgs/by-name/co/coolprop/update.sh

diff --git a/pkgs/by-name/co/coolprop/package.nix b/pkgs/by-name/co/coolprop/package.nix
new file mode 100644
index 000000000000..c024f425c529
--- /dev/null
+++ b/pkgs/by-name/co/coolprop/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  python3,
+  eigen,
+  fmt,
+  nlohmann_json,
+  valijson,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+
+assert lib.assertMsg (
+  enableShared || enableStatic
+) "coolprop: at least one of enableShared or enableStatic must be true";
+
+let
+  # Dependencies fetched via CPM.cmake at cmake configure time.
+  # When updating this package, verify and update the GIT_TAG commit hashes
+  # from cmake/dependencies.cmake.
+
+  # CoolProp's src/boost_charconv.cpp directly #includes
+  # "libs/charconv/src/from_chars.cpp" to compile Boost.CharConv into
+  # libCoolProp with hidden symbol visibility (avoiding a runtime Boost
+  # dependency). nixpkgs' boost.dev only installs public headers and does not
+  # ship libs/charconv/src, so we use CoolProp's pinned boost-headers subset.
+  boost_headers_src = fetchFromGitHub {
+    owner = "CoolProp";
+    repo = "boost-headers";
+    rev = "bb87178a4c27171ed91bfa9f314c0a71a8abcb8f";
+    hash = "sha256-djo304RSFjY2coDPD1VrMirkdQ5YZHjjYdfMtkrV/fo=";
+  };
+
+  if97_src = fetchFromGitHub {
+    owner = "CoolProp";
+    repo = "IF97";
+    rev = "50b6559a7dd91e5b88fd681b86ba52f221ef40c3";
+    hash = "sha256-u5OVzI7mWTi7jxvz0v9qoNPax+HneiqqiffjCe6XOkU=";
+  };
+
+  refprop_headers_src = fetchFromGitHub {
+    owner = "CoolProp";
+    repo = "REFPROP-headers";
+    rev = "b4faab1b73911c32c4b69c526c7e92f74edb67de";
+    hash = "sha256-mfGglyfF7NjkpsWSMwqYWSSH+d6PH9ey7MasLznARQA=";
+  };
+
+  multicomplex_src = fetchFromGitHub {
+    owner = "usnistgov";
+    repo = "multicomplex";
+    rev = "39bf9ca52c7882ff0788bb9087c7548ebd8fba4c";
+    hash = "sha256-iFcOl3BPZarRGE/rd5mC7KAFrX2ooOAvx5z/efBSg/8=";
+  };
+
+  msgpack_c_src = fetchFromGitHub {
+    owner = "msgpack";
+    repo = "msgpack-c";
+    rev = "919908742b4fdbc575e77fe1a8657e70c9573c44";
+    hash = "sha256-kg4mpNiigfZ59ZeL8LXEHwtkLU8Po+vgRcUcgTJd+h4=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coolprop";
+  version = "8.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "CoolProp";
+    repo = "CoolProp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jyt5aGNw8Ut+frBWBq7DMvqD0ThUkCh/DXmxLCX42nY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    python3
+  ];
+
+  # Public C++ headers include Eigen and fmt, and both CoolPropConfig.cmake and
+  # coolprop.pc require them when COOLPROP_VENDOR_THIRD_PARTY=OFF.
+  propagatedBuildInputs = [
+    eigen
+    fmt
+  ];
+
+  buildInputs = [
+    nlohmann_json
+    valijson
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "COOLPROP_INSTALL_CMAKE_PACKAGE" true)
+    (lib.cmakeBool "COOLPROP_INSTALL_FLAT_HEADERS" false)
+    (lib.cmakeBool "COOLPROP_INSTALL_LEGACY_LAYOUT" false)
+    (lib.cmakeBool "COOLPROP_NO_EXAMPLES" true)
+    (lib.cmakeBool "COOLPROP_SHARED_LIBRARY" enableShared)
+    (lib.cmakeBool "COOLPROP_STATIC_LIBRARY" enableStatic)
+    (lib.cmakeBool "COOLPROP_VENDOR_THIRD_PARTY" false)
+    (lib.cmakeBool "FORCE_BITNESS_NATIVE" true)
+    "-DCPM_IF97_SOURCE=${if97_src}"
+    "-DCPM_REFPROP_headers_SOURCE=${refprop_headers_src}"
+    "-DCPM_boost_headers_SOURCE=${boost_headers_src}"
+    "-DCPM_msgpack-c_SOURCE=${msgpack_c_src}"
+    "-DCPM_multicomplex_SOURCE=${multicomplex_src}"
+    "-DCPM_nlohmann_json_SOURCE=${nlohmann_json}"
+    "-DCPM_valijson_SOURCE=${valijson}"
+  ];
+
+  passthru = {
+    cpmSources = {
+      boost_headers = boost_headers_src;
+      IF97 = if97_src;
+      REFPROP_headers = refprop_headers_src;
+      multicomplex = multicomplex_src;
+      msgpack_c = msgpack_c_src;
+    };
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Thermophysical property database and code for fluids";
+    homepage = "http://www.coolprop.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hzeller ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/co/coolprop/update.sh b/pkgs/by-name/co/coolprop/update.sh
new file mode 100755
index 000000000000..c46c98979664
--- /dev/null
+++ b/pkgs/by-name/co/coolprop/update.sh
@@ -0,0 +1,81 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=. -i bash -p bash common-updater-scripts coreutils curl gawk jq nix
+# shellcheck shell=bash
+
+set -euo pipefail
+
+attrPath="${UPDATE_NIX_ATTR_PATH:-coolprop}"
+
+curl_args=(--silent --show-error --fail)
+if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+  curl_args+=(--header "Authorization: Bearer $GITHUB_TOKEN")
+fi
+
+latestTag=$(
+  curl "${curl_args[@]}" "https://api.github.com/repos/CoolProp/CoolProp/releases/latest" |
+    jq --exit-status --raw-output '.tag_name'
+)
+latestVersion="${latestTag#v}"
+currentVersion="${UPDATE_NIX_OLD_VERSION:-$(nix-instantiate --eval --strict --raw -A "$attrPath.version")}"
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+  echo "coolprop is already up to date: $currentVersion"
+  exit 0
+fi
+
+echo "Updating coolprop from $currentVersion to $latestVersion"
+update-source-version "$attrPath" "$latestVersion"
+
+# Fetch the updated source so we can read the exact CPM dependency revisions
+# pinned in cmake/dependencies.cmake.
+src=$(nix-build --no-out-link -A "$attrPath.src")
+depsCmake="$src/cmake/dependencies.cmake"
+
+extract_cpm_git_tag() {
+  local dep_name=$1
+  awk -v dep="$dep_name" '
+    /CPMAddPackage[[:space:]]*\(/ { in_block = 1; matched = 0; next }
+    in_block && /^[[:space:]]*\)/ { in_block = 0; matched = 0; next }
+    in_block && $1 == "NAME" {
+      val = $2
+      gsub(/^"|"$/, "", val)
+      if (val == dep) matched = 1
+      next
+    }
+    matched && $1 == "GIT_TAG" {
+      val = $2
+      gsub(/^"|"$/, "", val)
+      print val
+      exit
+    }
+  ' "$depsCmake"
+}
+
+# Map CPM package names in cmake/dependencies.cmake to passthru.cpmSources keys.
+declare -A cpm_deps=(
+  [boost_headers]=boost_headers
+  [IF97]=IF97
+  [REFPROP_headers]=REFPROP_headers
+  [multicomplex]=multicomplex
+  [msgpack-c]=msgpack_c
+)
+
+for cpm_name in boost_headers IF97 REFPROP_headers multicomplex msgpack-c; do
+  source_key="cpmSources.${cpm_deps[$cpm_name]}"
+  new_rev=$(extract_cpm_git_tag "$cpm_name")
+  if [[ -z "$new_rev" ]]; then
+    echo "Failed to find GIT_TAG for CPM package '$cpm_name' in $depsCmake" >&2
+    exit 1
+  fi
+
+  old_rev=$(nix-instantiate --eval --strict --raw -A "$attrPath.$source_key.rev")
+  if [[ "$old_rev" != "$new_rev" ]]; then
+    echo "Updating $cpm_name from $old_rev to $new_rev"
+    update-source-version "$attrPath" \
+      --ignore-same-version \
+      --source-key="$source_key" \
+      --rev="$new_rev"
+  else
+    echo "$cpm_name is already up to date: $old_rev"
+  fi
+done
