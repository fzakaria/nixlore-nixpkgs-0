From: "BigBoggle" <zekeboggs10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] material-black-colors: renamed to material-black-colors-icons
Date: Thu, 23 Apr 2026 00:33:20 +0000
Message-ID: <512600.patch.fcc5995c5740@nixpkgs.nixlore.dev>
In-Reply-To: <512600@nixpkgs.nixlore.dev>
References: <512600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512600/commits/fcc5995c574008503363ba27912d632caab28d2d
X-GitHub-Login: BigBoggle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package fetches from a repo that also includes similarly named gtk
themes in addition to these icons, so the original name was a bit
confusing.

Added BigBoggle as a maintainer for this package.
---
 .../material-black-colors-icons/package.nix   | 77 +++++++++++++++++++
 .../ma/material-black-colors/package.nix      | 75 ------------------
 2 files changed, 77 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ma/material-black-colors-icons/package.nix
 delete mode 100644 pkgs/by-name/ma/material-black-colors/package.nix

diff --git a/pkgs/by-name/ma/material-black-colors-icons/package.nix b/pkgs/by-name/ma/material-black-colors-icons/package.nix
new file mode 100644
index 000000000000..4ed8c28b55b1
--- /dev/null
+++ b/pkgs/by-name/ma/material-black-colors-icons/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  iconColorVariants ? [ ], # default: install all icons
+}:
+
+let
+  pname = "material-black-colors-icons";
+  iconColorVariantList = [
+    "MB-Blueberry-Suru-GLOW"
+    "MB-Cherry-Suru-GLOW"
+    "MB-Lime-Suru-GLOW"
+    "MB-Mango-Suru-GLOW"
+    "MB-Pistachio-Suru-GLOW"
+    "MB-Plum-Suru-GLOW"
+    "Material-Black-Blueberry-Numix-FLAT"
+    "Material-Black-Blueberry-Numix"
+    "Material-Black-Blueberry-Suru"
+    "Material-Black-Cherry-Numix-FLAT"
+    "Material-Black-Cherry-Numix"
+    "Material-Black-Cherry-Suru"
+    "Material-Black-Lime-Numix-FLAT"
+    "Material-Black-Lime-Numix"
+    "Material-Black-Lime-Suru"
+    "Material-Black-Mango-Numix-FLAT"
+    "Material-Black-Mango-Numix"
+    "Material-Black-Mango-Suru"
+    "Material-Black-Pistachio-Numix-FLAT"
+    "Material-Black-Pistachio-Numix"
+    "Material-Black-Pistachio-Suru"
+    "Material-Black-Plum-Numix-FLAT"
+    "Material-Black-Plum-Numix"
+    "Material-Black-Plum-Suru"
+  ];
+
+in
+lib.checkListOfEnum "${pname}: color variants" iconColorVariantList iconColorVariants
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2020-12-17";
+
+    src = fetchFromGitHub {
+      owner = "rtlewis88";
+      repo = "rtl88-Themes";
+      rev = "3864d851aac7f4e76cf23717aee104de234aef74";
+      hash = "sha256-BUJMd6Ltq16/HqqDbB5VDGIRSzLivXxNYZPT9sd6oTI=";
+    };
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/share/icons
+      cp -r ${
+        lib.concatStringsSep " " (
+          if iconColorVariants != [ ] then iconColorVariants else iconColorVariantList
+        )
+      } $out/share/icons/
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    meta = {
+      description = "Material Black Colors Icons";
+      homepage = "https://github.com/rtlewis88/rtl88-Themes/tree/material-black-COLORS";
+      maintainers = with lib.maintainers; [
+        bigboggle
+      ];
+      platforms = lib.platforms.all;
+      license = with lib.licenses; [
+        gpl3Plus
+        mit
+      ];
+    };
+  }
diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
deleted file mode 100644
index c8e99075f1f1..000000000000
--- a/pkgs/by-name/ma/material-black-colors/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  colorVariants ? [ ], # default: install all icons
-}:
-
-let
-  pname = "material-black-colors";
-  colorVariantList = [
-    "MB-Blueberry-Suru-GLOW"
-    "MB-Cherry-Suru-GLOW"
-    "MB-Lime-Suru-GLOW"
-    "MB-Mango-Suru-GLOW"
-    "MB-Pistachio-Suru-GLOW"
-    "MB-Plum-Suru-GLOW"
-    "Material-Black-Blueberry-Numix-FLAT"
-    "Material-Black-Blueberry-Numix"
-    "Material-Black-Blueberry-Suru"
-    "Material-Black-Cherry-Numix-FLAT"
-    "Material-Black-Cherry-Numix"
-    "Material-Black-Cherry-Suru"
-    "Material-Black-Lime-Numix-FLAT"
-    "Material-Black-Lime-Numix"
-    "Material-Black-Lime-Suru"
-    "Material-Black-Mango-Numix-FLAT"
-    "Material-Black-Mango-Numix"
-    "Material-Black-Mango-Suru"
-    "Material-Black-Pistachio-Numix-FLAT"
-    "Material-Black-Pistachio-Numix"
-    "Material-Black-Pistachio-Suru"
-    "Material-Black-Plum-Numix-FLAT"
-    "Material-Black-Plum-Numix"
-    "Material-Black-Plum-Suru"
-  ];
-
-in
-lib.checkListOfEnum "${pname}: color variants" colorVariantList colorVariants
-
-  stdenvNoCC.mkDerivation
-  {
-    inherit pname;
-    version = "0-unstable-2020-12-17";
-
-    src = fetchFromGitHub {
-      owner = "rtlewis88";
-      repo = "rtl88-Themes";
-      rev = "3864d851aac7f4e76cf23717aee104de234aef74";
-      hash = "sha256-BUJMd6Ltq16/HqqDbB5VDGIRSzLivXxNYZPT9sd6oTI=";
-    };
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share/icons
-      cp -r ${
-        lib.concatStringsSep " " (if colorVariants != [ ] then colorVariants else colorVariantList)
-      } $out/share/icons/
-      runHook postInstall
-    '';
-
-    dontFixup = true;
-
-    meta = {
-      description = "Material Black Colors icons";
-      homepage = "https://github.com/rtlewis88/rtl88-Themes/tree/material-black-COLORS";
-      maintainers = with lib.maintainers; [
-        bigboggle
-      ];
-      platforms = lib.platforms.all;
-      license = with lib.licenses; [
-        gpl3Plus
-        mit
-      ];
-    };
-  }
