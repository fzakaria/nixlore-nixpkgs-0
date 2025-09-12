From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.scikit-build-core: fix `cmakeFlags`
Date: Fri, 12 Sep 2025 00:27:34 +0000
Message-ID: <442242.patch.7c98af33bec5@nixpkgs.nixlore.dev>
In-Reply-To: <442242@nixpkgs.nixlore.dev>
References: <442242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442242/commits/7c98af33bec55022043f16da7cc3f97947adcf62
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken when using multiple `cmakeFlags` without
`__structuredAttrs`, because `args+=($cmakeFlags)` wouldn’t split
it on whitespace. Let’s do something much cleaner instead.
---
 .../scikit-build-core/append-cmakeFlags.sh      | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh b/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
index 30b05ff99daf..cdba9eb84d79 100644
--- a/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
+++ b/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
@@ -1,18 +1,9 @@
 scikitBuildFlagsHook() {
-  OLD_IFS="$IFS"
-  IFS=';'
+  concatTo flagsArray cmakeFlags cmakeFlagsArray
 
-  local args=()
-  if [[ -n "$SKBUILD_CMAKE_ARGS" ]]; then
-    read -ra existing_args <<< "$SKBUILD_CMAKE_ARGS"
-    args+=("${existing_args[@]}")
-  fi
-  args+=($cmakeFlags)
-  args+=("${cmakeFlagsArray[@]}")
-  export SKBUILD_CMAKE_ARGS="${args[*]}"
-
-  IFS="$OLD_IFS"
-  unset OLD_IFS
+  for arg in "${flagsArray[@]}"; do
+    appendToVar pypaBuildFlags "-Ccmake.args=$arg"
+  done
 }
 
 preConfigureHooks+=(scikitBuildFlagsHook)
