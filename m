From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tau-hydrogen: tau-hydrogen: fix build
Date: Tue, 18 Nov 2025 02:58:05 +0000
Message-ID: <462763.patch.8acbd6de8f0c@nixpkgs.nixlore.dev>
In-Reply-To: <462763@nixpkgs.nixlore.dev>
References: <462763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462763/commits/8acbd6de8f0c3cdb5fd311c66f25171b8a8bf3c9
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tau-hydrogen/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tau-hydrogen/package.nix b/pkgs/by-name/ta/tau-hydrogen/package.nix
index e4fbc333a48e..91783ed18c95 100644
--- a/pkgs/by-name/ta/tau-hydrogen/package.nix
+++ b/pkgs/by-name/ta/tau-hydrogen/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  stdenvNoCC,
   lib,
   fetchFromGitHub,
   meson,
@@ -8,7 +8,7 @@
   xcursorgen,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tau-hydrogen";
   version = "1.0.16";
 
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     xcursorgen
   ];
 
+  postInstall = ''
+    find "$out" -xtype l -delete
+  '';
+
   meta = {
     description = "GTK icon theme for tauOS";
     homepage = "https://github.com/tau-OS/tau-hydrogen";
