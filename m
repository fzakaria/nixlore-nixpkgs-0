From: "sdupouy" <dupouy.mp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] arsenik: rename to kanata-config-aekeynox
Date: Sat, 17 Oct 2026 20:46:08 +0000
Message-ID: <575397.patch.200bcdb427c9@nixpkgs.nixlore.dev>
In-Reply-To: <575397@nixpkgs.nixlore.dev>
References: <575397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575397/commits/200bcdb427c98f10b1b0de1fd7d0151f09f8ea41
X-GitHub-Login: severindupouy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repository moved to OneDeadKey/kanata-config-aekeynox.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/hardware/arsenik.nix   |  2 +-
 pkgs/by-name/ar/arsenik/package.nix           | 37 -----------------
 .../ka/kanata-config-aekeynox/package.nix     | 40 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 42 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/ar/arsenik/package.nix
 create mode 100644 pkgs/by-name/ka/kanata-config-aekeynox/package.nix

diff --git a/nixos/modules/services/hardware/arsenik.nix b/nixos/modules/services/hardware/arsenik.nix
index aa6ad4795f8b..adbebe0937b2 100644
--- a/nixos/modules/services/hardware/arsenik.nix
+++ b/nixos/modules/services/hardware/arsenik.nix
@@ -10,7 +10,7 @@ in
 {
   options.services.arsenik = {
     enable = lib.mkEnableOption "A 33-key layout that works with all keyboards.";
-    package = lib.mkPackageOption pkgs "arsenik" { };
+    package = lib.mkPackageOption pkgs "kanata-config-aekeynox" { };
     tap_timeout = lib.mkOption {
       default = 200;
       description = "The key must be pressed twice in XX ms to enable repetitions.";
diff --git a/pkgs/by-name/ar/arsenik/package.nix b/pkgs/by-name/ar/arsenik/package.nix
deleted file mode 100644
index 216d1e350482..000000000000
--- a/pkgs/by-name/ar/arsenik/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "arsenik";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "OneDeadKey";
-    repo = "arsenik";
-    tag = finalAttrs.version;
-    hash = "sha256-qY+SRWvZoy3iwsoZbzN5+TVWNIe3WWXkUGu/9MT20AU=";
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share
-    cp -r kanata $out/share/arsenik
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "33-key layout that works with all keyboards";
-    homepage = "https://github.com/OneDeadKey/arsenik";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ nim65s ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/by-name/ka/kanata-config-aekeynox/package.nix b/pkgs/by-name/ka/kanata-config-aekeynox/package.nix
new file mode 100644
index 000000000000..f68f084a9ba0
--- /dev/null
+++ b/pkgs/by-name/ka/kanata-config-aekeynox/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kanata-config-aekeynox";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "OneDeadKey";
+    repo = "arsenik";
+    tag = finalAttrs.version;
+    hash = "sha256-qY+SRWvZoy3iwsoZbzN5+TVWNIe3WWXkUGu/9MT20AU=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r kanata $out/share/arsenik
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "33-key layout that works with all keyboards";
+    homepage = "https://github.com/OneDeadKey/arsenik";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a7ea3ccf2ae..7dad5b018224 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -358,6 +358,7 @@ mapAliases {
   argo-expr = throw "'argo-expr' has been removed since the application has been unmaintained upstream since July 2023"; # Added 2026-10-08
   aria = throw "'aria' has been renamed to/replaced by 'aria2'"; # Converted to throw 2025-10-27
   arrayfire = throw "arrayfire was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
+  arsenik = warnAlias "'arsenik' has been renamed to 'kanata-config-aekeynox'" kanata-config-aekeynox; # Added 2026-10-17
   artha = throw "'artha' has been removed, as the packaged GTK 2 application is unmaintained upstream. Consider using 'wordnet' instead."; # Added 2026-05-22
   artichoke = throw "artichoke has been removed due to being archived upstream."; # Added 2025-11-04
   artim-dark = aritim-dark; # Added 2025-07-27
