From: "rtk" <r@faretek.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-thumbnailer-apk: init at 2.0
Date: Fri, 04 Dec 2026 21:03:59 +0000
Message-ID: <597654.patch.c967b8b7fd90@nixpkgs.nixlore.dev>
In-Reply-To: <597654@nixpkgs.nixlore.dev>
References: <597654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597654/commits/c967b8b7fd90f2e658e1b11cf2d45f04f582f9af
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 pkgs/kde/default.nix                          |  1 +
 .../kde-thumbnailer-apk/default.nix           | 45 +++++++++++++++++++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/kde/third-party/kde-thumbnailer-apk/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..185f43cabe0a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9411,6 +9411,12 @@
     githubId = 8073;
     name = "Francois-Rene Rideau";
   };
+  faretek = {
+    email = "r@faretek.dev";
+    github = "faretek1";
+    githubId = 107722825;
+    name = "faretek";
+  };
   farnoy = {
     email = "jakub@okonski.org";
     github = "farnoy";
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2b7d55a76741..04f55f05f09b 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -94,6 +94,7 @@ let
         applet-window-buttons6 = self.callPackage ./third-party/applet-window-buttons6 { };
         dynamic-workspaces = self.callPackage ./third-party/dynamic-workspaces { };
         karousel = self.callPackage ./third-party/karousel { };
+        kde-thumbnailer-apk = self.callPackage ./third-party/kde-thumbnailer-apk { };
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
diff --git a/pkgs/kde/third-party/kde-thumbnailer-apk/default.nix b/pkgs/kde/third-party/kde-thumbnailer-apk/default.nix
new file mode 100644
index 000000000000..8788448f89b0
--- /dev/null
+++ b/pkgs/kde/third-party/kde-thumbnailer-apk/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kio,
+  libzip,
+  shared-mime-info,
+  cmake,
+}:
+stdenv.mkDerivation rec {
+  name = "kde-thumbnailer-apk";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "z3ntu";
+    repo = "kde-thumbnailer-apk";
+    rev = "v${version}";
+    hash = "sha256-ANh9K6NLN261ByAays4Oh2CC7vnf/qLoLf9VlEENLv4=";
+  };
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    kio
+    libzip
+    shared-mime-info
+  ];
+
+  meta = {
+    description = "Preview image generator plugin for Android Application Package files";
+    homepage = "https://github.com/z3ntu/kde-thumbnailer-apk";
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Only
+        gpl3Only
+        gpl3Plus
+      ]; # LicenseRef-KDE-Accepted-GPL
+    maintainers = with lib.maintainers; [ faretek ];
+  };
+}
