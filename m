From: "Matteo Bonesoli" <snifex@phnxdev.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hareToolsHook: init
Date: Mon, 29 Jun 2026 01:47:34 +0000
Message-ID: <536505.patch.ac73663b9692@nixpkgs.nixlore.dev>
In-Reply-To: <536505@nixpkgs.nixlore.dev>
References: <536505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536505/commits/ac73663b969252c510898d6d5214e5d6efc05987
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/hare-tools/hare-tools-hook.nix          | 15 +++++++++++++++
 .../tools/hare-tools/hare-tools-hook.sh           |  8 ++++++++
 pkgs/top-level/all-packages.nix                   |  1 +
 3 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/tools/hare-tools/hare-tools-hook.nix
 create mode 100644 pkgs/development/tools/hare-tools/hare-tools-hook.sh

diff --git a/pkgs/development/tools/hare-tools/hare-tools-hook.nix b/pkgs/development/tools/hare-tools/hare-tools-hook.nix
new file mode 100644
index 000000000000..f1a5fd740868
--- /dev/null
+++ b/pkgs/development/tools/hare-tools/hare-tools-hook.nix
@@ -0,0 +1,15 @@
+{
+  hareHook,
+  makeSetupHook,
+  lib
+}:
+
+makeSetupHook {
+  name = "hare-tools-hook";
+  propagatedBuildInputs = [ hareHook ];
+  maintainers = with lib.maintainers; [ snifexx ];
+  meta = {
+    description = "Setup hook for the Hare tools";
+    inherit (hareHook.meta) badPlatforms platforms;
+  };
+} ./hare-tools-hook.sh
diff --git a/pkgs/development/tools/hare-tools/hare-tools-hook.sh b/pkgs/development/tools/hare-tools/hare-tools-hook.sh
new file mode 100644
index 000000000000..0f79fd32b2a7
--- /dev/null
+++ b/pkgs/development/tools/hare-tools/hare-tools-hook.sh
@@ -0,0 +1,8 @@
+addHareToolpath() {
+  readonly toolpath="${1-}/libexec/hare"
+  if [[ -d "$toolpath" ]]; then
+    addToSearchPath HARE_TOOLPATH "$toolpath"
+  fi
+}
+
+addEnvHooks "$hostOffset" addHareToolpath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b100486f0c2a..7cc7f7fcadba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7317,6 +7317,7 @@ with pkgs;
   ### DEVELOPMENT / HARE
 
   hareHook = callPackage ../by-name/ha/hare/hook.nix { };
+  hareToolsHook = callPackage ../development/tools/hare-tools/hare-tools-hook.nix { };
 
   ### DEVELOPMENT / JAVA MODULES
 
