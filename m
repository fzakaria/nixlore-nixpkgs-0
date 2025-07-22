From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gp-saml-gui: migrate to by-name
Date: Tue, 22 Jul 2025 16:15:18 +0000
Message-ID: <427492.patch.8e41855fcdea@nixpkgs.nixlore.dev>
In-Reply-To: <427492@nixpkgs.nixlore.dev>
References: <427492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427492/commits/8e41855fcdea5a4c9e6915fc39cc4c93126b7b74
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gp-saml-gui: refactor buildPythonPackage and meta
---
 pkgs/by-name/gp/gp-saml-gui/package.nix       | 56 +++++++++++++++++++
 pkgs/tools/networking/gp-saml-gui/default.nix | 54 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 56 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/gp/gp-saml-gui/package.nix
 delete mode 100644 pkgs/tools/networking/gp-saml-gui/default.nix

diff --git a/pkgs/by-name/gp/gp-saml-gui/package.nix b/pkgs/by-name/gp/gp-saml-gui/package.nix
new file mode 100644
index 000000000000..a33f5e505b14
--- /dev/null
+++ b/pkgs/by-name/gp/gp-saml-gui/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+  glib-networking,
+  gobject-introspection,
+  openconnect,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "gp-saml-gui";
+  version = "0.1+20240731-${lib.strings.substring 0 7 src.rev}";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "dlenski";
+    repo = "gp-saml-gui";
+    rev = "c46af04b3a6325b0ecc982840d7cfbd1629b6d43";
+    hash = "sha256-4MFHad1cuCWawy2hrqdXOgud0pXpYiV9J3Jwqyg4Udk=";
+  };
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux glib-networking;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    gobject-introspection
+    glib-networking
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      requests
+      pygobject3
+    ]
+    ++ [
+      openconnect
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set WEBKIT_DISABLE_COMPOSITING_MODE "1"
+    )
+  '';
+
+  meta = {
+    description = "Interactively authenticate to GlobalProtect VPNs that require SAML";
+    mainProgram = "gp-saml-gui";
+    homepage = "https://github.com/dlenski/gp-saml-gui";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pallix ];
+  };
+}
diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
deleted file mode 100644
index f297f189851f..000000000000
--- a/pkgs/tools/networking/gp-saml-gui/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildPythonPackage,
-  webkitgtk_4_1,
-  wrapGAppsHook3,
-  glib-networking,
-  gobject-introspection,
-  openconnect,
-  pygobject3,
-  requests,
-}:
-buildPythonPackage rec {
-  pname = "gp-saml-gui";
-  version = "0.1+20240731-${lib.strings.substring 0 7 src.rev}";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "dlenski";
-    repo = "gp-saml-gui";
-    rev = "c46af04b3a6325b0ecc982840d7cfbd1629b6d43";
-    sha256 = "sha256-4MFHad1cuCWawy2hrqdXOgud0pXpYiV9J3Jwqyg4Udk=";
-  };
-
-  buildInputs = lib.optional stdenv.hostPlatform.isLinux glib-networking;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    gobject-introspection
-    glib-networking
-  ];
-
-  propagatedBuildInputs = [
-    requests
-    pygobject3
-    openconnect
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux webkitgtk_4_1;
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --set WEBKIT_DISABLE_COMPOSITING_MODE "1"
-    )
-  '';
-
-  meta = with lib; {
-    description = "Interactively authenticate to GlobalProtect VPNs that require SAML";
-    mainProgram = "gp-saml-gui";
-    homepage = "https://github.com/dlenski/gp-saml-gui";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.pallix ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..3256fd5c8850 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1085,8 +1085,6 @@ with pkgs;
     }
   );
 
-  gp-saml-gui = python3Packages.callPackage ../tools/networking/gp-saml-gui { };
-
   inherit (callPackages ../tools/networking/ivpn/default.nix { })
     ivpn
     ivpn-service
