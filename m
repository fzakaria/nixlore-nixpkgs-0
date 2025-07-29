From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kguiaddons: fix darwin build
Date: Tue, 29 Jul 2025 14:36:08 +0000
Message-ID: <429372.patch.785af47c5a3e@nixpkgs.nixlore.dev>
In-Reply-To: <429372@nixpkgs.nixlore.dev>
References: <429372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429372/commits/785af47c5a3eaca6289a36a8ce5d6090bf3ffe13
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kguiaddons.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kguiaddons.nix b/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
index 01a1a12ccaf3..f86b9a31f87d 100644
--- a/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
+++ b/pkgs/development/libraries/kde-frameworks/kguiaddons.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   mkDerivation,
   extra-cmake-modules,
   wayland-scanner,
@@ -13,10 +15,14 @@ mkDerivation {
 
   nativeBuildInputs = [
     extra-cmake-modules
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland-scanner
   ];
   buildInputs = [
     qtx11extras
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
     plasma-wayland-protocols
   ];
