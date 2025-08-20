From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] scikit-build-core: Add setup hook to handle cmake flags
Date: Wed, 20 Aug 2025 18:39:32 +0000
Message-ID: <435351.patch.5c1643066dd6@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351/commits/5c1643066dd6352a9cb2c86fa0a60b98e74d7bd7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikit-build-core/append-cmakeFlags.sh     | 18 ++++++++++++++++++
 .../scikit-build-core/default.nix              |  3 +++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh

diff --git a/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh b/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
new file mode 100644
index 000000000000..30b05ff99daf
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-build-core/append-cmakeFlags.sh
@@ -0,0 +1,18 @@
+scikitBuildFlagsHook() {
+  OLD_IFS="$IFS"
+  IFS=';'
+
+  local args=()
+  if [[ -n "$SKBUILD_CMAKE_ARGS" ]]; then
+    read -ra existing_args <<< "$SKBUILD_CMAKE_ARGS"
+    args+=("${existing_args[@]}")
+  fi
+  args+=($cmakeFlags)
+  args+=("${cmakeFlagsArray[@]}")
+  export SKBUILD_CMAKE_ARGS="${args[*]}"
+
+  IFS="$OLD_IFS"
+  unset OLD_IFS
+}
+
+preConfigureHooks+=(scikitBuildFlagsHook)
diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index d4f73945c8be..6cf05ed16ac7 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -75,6 +75,9 @@ buildPythonPackage rec {
 
   # cmake is only used for tests
   dontUseCmakeConfigure = true;
+  setupHooks = [
+    ./append-cmakeFlags.sh
+  ];
 
   disabledTestMarks = [
     "isolated"
