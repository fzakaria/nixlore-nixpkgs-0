From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beebeep: migrate to by-name
Date: Sun, 20 Jul 2025 15:32:13 +0000
Message-ID: <426963.patch.9ba5223b7172@nixpkgs.nixlore.dev>
In-Reply-To: <426963@nixpkgs.nixlore.dev>
References: <426963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426963/commits/9ba5223b7172a7358f498e7640c62634bcba32ea
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beebeep/default.nix | 45 --------------------
 pkgs/by-name/be/beebeep/package.nix          | 45 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/office/beebeep/default.nix
 create mode 100644 pkgs/by-name/be/beebeep/package.nix

diff --git a/pkgs/applications/office/beebeep/default.nix b/pkgs/applications/office/beebeep/default.nix
deleted file mode 100644
index 970680b8251a..000000000000
--- a/pkgs/applications/office/beebeep/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchzip,
-  wrapQtAppsHook,
-  autoPatchelfHook,
-  qtbase,
-  qtmultimedia,
-  qtx11extras,
-}:
-
-mkDerivation rec {
-  pname = "beebeep";
-  version = "5.8.6";
-
-  src = fetchzip {
-    url = "https://netix.dl.sourceforge.net/project/beebeep/Linux/beebeep-${version}-qt5-amd64.tar.gz";
-    sha256 = "sha256-YDgFRXFBM1tjLP99mHYJadgccHJYYPAZ1kqR+FngLKU=";
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtx11extras
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp * $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.beebeep.net/";
-    description = "BeeBEEP is the free office messenger that is indispensable in all those places where privacy and security are an essential requirement";
-    mainProgram = "beebeep";
-    platforms = platforms.linux;
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mglolenstine ];
-  };
-}
diff --git a/pkgs/by-name/be/beebeep/package.nix b/pkgs/by-name/be/beebeep/package.nix
new file mode 100644
index 000000000000..970680b8251a
--- /dev/null
+++ b/pkgs/by-name/be/beebeep/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  mkDerivation,
+  fetchzip,
+  wrapQtAppsHook,
+  autoPatchelfHook,
+  qtbase,
+  qtmultimedia,
+  qtx11extras,
+}:
+
+mkDerivation rec {
+  pname = "beebeep";
+  version = "5.8.6";
+
+  src = fetchzip {
+    url = "https://netix.dl.sourceforge.net/project/beebeep/Linux/beebeep-${version}-qt5-amd64.tar.gz";
+    sha256 = "sha256-YDgFRXFBM1tjLP99mHYJadgccHJYYPAZ1kqR+FngLKU=";
+  };
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    qtx11extras
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp * $out/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.beebeep.net/";
+    description = "BeeBEEP is the free office messenger that is indispensable in all those places where privacy and security are an essential requirement";
+    mainProgram = "beebeep";
+    platforms = platforms.linux;
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ mglolenstine ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbac4f528229..ee934fd9d95d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -296,8 +296,6 @@ with pkgs;
     opencv = opencv.override { enableGtk3 = true; };
   };
 
-  beebeep = libsForQt5.callPackage ../applications/office/beebeep { };
-
   bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
 
   # Zip file format only allows times after year 1980, which makes e.g. Python
