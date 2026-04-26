From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/44] licensedigger: 0-unstable-2024-08-28 -> 0-unstable-2025-08-19, build with Qt6
Date: Sun, 26 Apr 2026 12:56:56 +0000
Message-ID: <513691.patch.9a774e7dd62a@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/9a774e7dd62a9fd44fbd8a4d29bf2bfb1b1359ec
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/licensedigger/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/licensedigger/package.nix b/pkgs/by-name/li/licensedigger/package.nix
index 9035c07c27d4..296cf780454a 100644
--- a/pkgs/by-name/li/licensedigger/package.nix
+++ b/pkgs/by-name/li/licensedigger/package.nix
@@ -3,32 +3,31 @@
   fetchFromGitLab,
   stdenv,
   cmake,
-  extra-cmake-modules,
-  libsForQt5,
+  kdePackages,
+  qt6,
 }:
 stdenv.mkDerivation {
   pname = "licensedigger";
-  version = "0-unstable-2024-08-28";
+  version = "0-unstable-2025-08-19";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "SDK";
     repo = "licensedigger";
-    rev = "cc4b24d3fb67afa8fb0a9ef61210588958eaf0f5";
-    hash = "sha256-/ZEja+iDx0lVkJaLshPd1tZD4ZUspVeFHY1TNXjr4qg=";
+    rev = "711236617bfdeb4f72fecec3ab29bc25806337e5";
+    hash = "sha256-IuH7K2Hhhdzw01fypiabv8/tClt+0rr4j94JAy8VKN4=";
   };
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    libsForQt5.qtbase
+    qt6.qtbase
   ];
 
-  dontWrapQtApps = true;
-
   meta = {
     description = "Tools to convert existing license headers to SPDX compliant headers";
     homepage = "https://invent.kde.org/sdk/licensedigger";
