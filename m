From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.sierra-breeze-enhanced: fix build for QT 6.10
Date: Thu, 16 Apr 2026 08:55:18 +0000
Message-ID: <510532.patch.abcbd77fb89f@nixpkgs.nixlore.dev>
In-Reply-To: <510532@nixpkgs.nixlore.dev>
References: <510532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510532/commits/abcbd77fb89fa3e5ca637af709fa2da3b7f5785c
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #510506
https://github.com/kupiqu/SierraBreezeEnhanced/pull/155
---
 .../kwin-decorations/sierra-breeze-enhanced/default.nix   | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
index 835c51aaa9d8..9b0a0e6d7a36 100644
--- a/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
+++ b/pkgs/data/themes/kwin-decorations/sierra-breeze-enhanced/default.nix
@@ -6,6 +6,7 @@
   wrapQtAppsHook,
   kwin,
   lib,
+  fetchpatch2,
 }:
 stdenv.mkDerivation rec {
   pname = "sierra-breeze-enhanced";
@@ -18,6 +19,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-7mQnJCQr/zm9zEdg2JPr7jQn8uajyCXvyYRQZWxG+Q8=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/kupiqu/SierraBreezeEnhanced/pull/155.patch";
+      hash = "sha256-taj7AqiewiUU4wOTKPgfvua0rDuQ8ssH+/maxz/A3G8=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
