From: "Matteo Bonesoli" <snifex@phnxdev.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixed CI problems for hareToolsHook and hareTools.hare-update
Date: Mon, 29 Jun 2026 01:47:36 +0000
Message-ID: <536505.patch.6eb19908885d@nixpkgs.nixlore.dev>
In-Reply-To: <536505@nixpkgs.nixlore.dev>
References: <536505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536505/commits/6eb19908885d01cd1c0fb80e1cf9c508397b5157
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hare-tools-hook/hare-tools-hook.nix        | 15 +++++++++++++++
 .../by-name/ha/hare-tools-hook/hare-tools-hook.sh |  8 ++++++++
 .../tools/hare-tools/hare-tools-hook.nix          | 15 ---------------
 .../tools/hare-tools/hare-tools-hook.sh           |  8 --------
 .../tools/hare-tools/hare-update/default.nix      |  2 +-
 pkgs/top-level/all-packages.nix                   |  2 +-
 6 files changed, 25 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.nix
 create mode 100644 pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.sh
 delete mode 100644 pkgs/development/tools/hare-tools/hare-tools-hook.nix
 delete mode 100644 pkgs/development/tools/hare-tools/hare-tools-hook.sh

diff --git a/pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.nix b/pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.nix
new file mode 100644
index 000000000000..f16614766ce4
--- /dev/null
+++ b/pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.nix
@@ -0,0 +1,15 @@
+{
+  hareHook,
+  makeSetupHook,
+  lib,
+}:
+
+makeSetupHook {
+  name = "hare-tools-hook";
+  propagatedBuildInputs = [ hareHook ];
+  meta = {
+    description = "Setup hook for the Hare tools";
+    maintainers = with lib.maintainers; [ snifexx ];
+    inherit (hareHook.meta) badPlatforms platforms;
+  };
+} ./hare-tools-hook.sh
diff --git a/pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.sh b/pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.sh
new file mode 100644
index 000000000000..f911c1e7c6fe
--- /dev/null
+++ b/pkgs/by-name/ha/hare-tools-hook/hare-tools-hook.sh
@@ -0,0 +1,8 @@
+addHareToolpath() {
+  local -r toolpath="${1-}/libexec/hare"
+  if [[ -d "$toolpath" ]]; then
+    addToSearchPath HARE_TOOLPATH "$toolpath"
+  fi
+}
+
+addEnvHooks "$hostOffset" addHareToolpath
diff --git a/pkgs/development/tools/hare-tools/hare-tools-hook.nix b/pkgs/development/tools/hare-tools/hare-tools-hook.nix
deleted file mode 100644
index fc1f8c202b7a..000000000000
--- a/pkgs/development/tools/hare-tools/hare-tools-hook.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  hareHook,
-  makeSetupHook,
-  lib
-}:
-
-makeSetupHook {
-  name = "hare-tools-hook";
-  propagatedBuildInputs = [ hareHook ];
-  meta = {
-    description = "Setup hook for the Hare tools";
-    maintainers = with lib.maintainers; [ snifexx ];
-    inherit (hareHook.meta) badPlatforms platforms;
-  };
-} ./hare-tools-hook.sh
diff --git a/pkgs/development/tools/hare-tools/hare-tools-hook.sh b/pkgs/development/tools/hare-tools/hare-tools-hook.sh
deleted file mode 100644
index f911c1e7c6fe..000000000000
--- a/pkgs/development/tools/hare-tools/hare-tools-hook.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-addHareToolpath() {
-  local -r toolpath="${1-}/libexec/hare"
-  if [[ -d "$toolpath" ]]; then
-    addToSearchPath HARE_TOOLPATH "$toolpath"
-  fi
-}
-
-addEnvHooks "$hostOffset" addHareToolpath
diff --git a/pkgs/development/tools/hare-tools/hare-update/default.nix b/pkgs/development/tools/hare-tools/hare-update/default.nix
index ad26a9888016..ac169d927a3e 100644
--- a/pkgs/development/tools/hare-tools/hare-update/default.nix
+++ b/pkgs/development/tools/hare-tools/hare-update/default.nix
@@ -2,7 +2,7 @@
   fetchFromSourcehut,
   hareToolsHook,
   lib,
-  stdenv
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee4dd06d33a6..5449579a33a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7319,7 +7319,7 @@ with pkgs;
   ### DEVELOPMENT / HARE
 
   hareHook = callPackage ../by-name/ha/hare/hook.nix { };
-  hareToolsHook = callPackage ../development/tools/hare-tools/hare-tools-hook.nix { };
+  hareToolsHook = callPackage ../by-name/ha/hare-tools-hook/hare-tools-hook.nix { };
 
   ### DEVELOPMENT / JAVA MODULES
 
