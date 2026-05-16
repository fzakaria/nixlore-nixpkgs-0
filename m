From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-support/cmake: set system name for Android
Date: Sat, 16 May 2026 14:47:26 +0000
Message-ID: <520956.patch.8f8026e75066@nixpkgs.nixlore.dev>
In-Reply-To: <520956@nixpkgs.nixlore.dev>
References: <520956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520956/commits/8f8026e75066ddd342fbe223ce1573fcd19620d2
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/lib/cmake.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/lib/cmake.nix b/pkgs/build-support/lib/cmake.nix
index a1a88d29ad2c..9609f4513636 100644
--- a/pkgs/build-support/lib/cmake.nix
+++ b/pkgs/build-support/lib/cmake.nix
@@ -7,6 +7,8 @@ let
     with platform;
     if isCygwin then
       "CYGWIN"
+    else if isAndroid then
+      "Android"
     else if isRedox then
       "Generic"
     else
@@ -22,6 +24,13 @@ let
     ++ optionals (stdenv.hostPlatform.uname.release != null) [
       "-DCMAKE_SYSTEM_VERSION=${stdenv.hostPlatform.uname.release}"
     ]
+    ++ optionals (stdenv.hostPlatform.uname.release == null && stdenv.hostPlatform.isAndroid) [
+      # This setting is for "Commonly used Android toolchain files that
+      # pre-date CMake upstream support" and disables CMake's way of
+      # interfering with them. Here we use it to prevent CMake from
+      # interefering with Nix's way of setting up androidsdk environments
+      "-DCMAKE_SYSTEM_VERSION=1"
+    ]
     ++ optionals (stdenv.hostPlatform.isDarwin) [
       "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
     ]
