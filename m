From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cimgui: init at 1.93.0
Date: Sat, 07 Mar 2026 21:56:05 +0000
Message-ID: <497714.patch.789965d2c673@nixpkgs.nixlore.dev>
In-Reply-To: <497714@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714/commits/789965d2c673a1bbe89d2c32061cf8b2bb7ac53e
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/ci/cimgui/package.nix | 72 ++++++++++++++++++++++++++++++
 pkgs/by-name/ci/cimgui/update.sh   | 29 ++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/ci/cimgui/package.nix
 create mode 100755 pkgs/by-name/ci/cimgui/update.sh

diff --git a/pkgs/by-name/ci/cimgui/package.nix b/pkgs/by-name/ci/cimgui/package.nix
new file mode 100644
index 000000000000..fc144cdc0d81
--- /dev/null
+++ b/pkgs/by-name/ci/cimgui/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation {
+  pname = "cimgui";
+  version = "1.93.0";
+
+  src = fetchFromGitHub {
+    owner = "cimgui";
+    repo = "cimgui";
+    rev = "2a6a93fccd10f275ee9206167dc9698f6f00fac1";
+    fetchSubmodules = true;
+    hash = "sha256-qogtGtvQhg2Lf3sU7h5T5g9WOY+CSMZQZ5yXKGH13c8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set_target_properties(cimgui PROPERTIES PREFIX "")' "" \
+      --replace-fail 'RUNTIME DESTINATION  .' 'RUNTIME DESTINATION bin' \
+      --replace-fail 'LIBRARY DESTINATION  .' 'LIBRARY DESTINATION lib' \
+      --replace-fail 'ARCHIVE DESTINATION  .' 'ARCHIVE DESTINATION lib'
+    # compiler wrapper introduced in nixpkgs searializes literal tabs using bash quoting, breaking clang's parser
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'IMGUI_IMPL_API=extern\t\"C\"\t)' '"IMGUI_IMPL_API=extern \"C\"")'
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "CIMGUI_TEST" true)
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    ./cimgui_test
+
+    runHook postCheck
+  '';
+
+  postInstall = ''
+    install -Dm644 ../cimgui.h $dev/include/cimgui.h
+    install -m644 ../imgui/*.h $dev/include/
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "C API for Dear ImGui";
+    homepage = "https://github.com/cimgui/cimgui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ci/cimgui/update.sh b/pkgs/by-name/ci/cimgui/update.sh
new file mode 100755
index 000000000000..bbc7c800c0ba
--- /dev/null
+++ b/pkgs/by-name/ci/cimgui/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq gnused nix
+
+set -euo pipefail
+
+# Upstream no longer creates release tags. Read the version of the generated API.
+rev=$(curl -fsSL https://api.github.com/repos/cimgui/cimgui/commits/docking_inter | jq -er .sha)
+header=$(curl -fsSL "https://raw.githubusercontent.com/cimgui/cimgui/$rev/cimgui.h")
+version=$(sed -nE 's|^//based on imgui.h file version "([0-9]+(\.[0-9]+)*[a-z]?)" .*|\1|p' <<< "$header")
+
+if [[ -z "$version" ]]; then
+  echo "The latest cimgui bindings do not target a released version of Dear ImGui" >&2
+  exit 1
+fi
+
+attrPath="${UPDATE_NIX_ATTR_PATH:-cimgui}"
+oldRev=$(nix-instantiate --eval --strict --json -A "$attrPath.src.rev" | jq -r .)
+oldVersion=$(nix-instantiate --eval --strict --json -A "$attrPath.version" | jq -r .)
+
+if [[ "$oldRev" == "$rev" && "$oldVersion" == "$version" ]]; then
+  echo "cimgui is already up to date ($version, $rev)"
+  exit 0
+fi
+
+args=(--ignore-same-version)
+if [[ "$oldRev" != "$rev" ]]; then
+  args+=(--rev="$rev")
+fi
+update-source-version "$attrPath" "$version" "${args[@]}"
