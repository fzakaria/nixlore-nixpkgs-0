From: "Kylie McClain" <kylie@somas.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-rounded-corners: add upstream patch for Qt >=6.10
Date: Fri, 24 Oct 2025 01:48:56 +0000
Message-ID: <455101.patch.554252cf6a00@nixpkgs.nixlore.dev>
In-Reply-To: <455101@nixpkgs.nixlore.dev>
References: <455101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455101/commits/554252cf6a0050f61038ae18c14bfb96c974e012
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kwin-decorations/kde-rounded-corners/default.nix      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
index d808ae3690a8..f90fa9a68697 100644
--- a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
+++ b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   extra-cmake-modules,
   wrapQtAppsHook,
@@ -23,6 +24,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-ef63PVG0JOHY4zyq5M5oAAcxtfhm1XOvpsxgSeXvgDo=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/matinlotfali/KDE-Rounded-Corners/commit/5d63212e65ed06ca65a2a7f0ad2436045b839ddd.patch";
+      hash = "sha256-wfjxMKRmJu3gflldNvWLghw5oFyyxY2ml1lsl/TVzxI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
