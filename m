From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblo: 0.32 -> 0.35
Date: Wed, 03 Jun 2026 19:17:17 +0000
Message-ID: <527699.patch.404357cbaa5e@nixpkgs.nixlore.dev>
In-Reply-To: <527699@nixpkgs.nixlore.dev>
References: <527699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527699/commits/404357cbaa5e74ae8c0f0274f235e2eed6d6ca27
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://liblo.sourceforge.net/NEWS.html
---
 pkgs/by-name/li/liblo/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index a959fe220bda..341c1036f914 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -2,20 +2,26 @@
   lib,
   stdenv,
   fetchurl,
+  doxygen,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblo";
-  version = "0.32";
+  version = "0.35";
 
   src = fetchurl {
     url = "mirror://sourceforge/liblo/liblo/${finalAttrs.version}/liblo-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-XfBfKgOV/FrJD2tTi4yCuyGUFAb9GnCnZcczakfXAgg=";
+    hash = "sha256-msxPflok8zRy6azX5Am3vWgQpG8KHzz+7Ooi1g86rhM=";
   };
 
+  nativeBuildInputs = [
+    doxygen
+  ];
+
   doCheck = false; # fails 1 out of 3 tests
 
   meta = {
+    changelog = "https://liblo.sourceforge.net/NEWS.html";
     description = "Lightweight library to handle the sending and receiving of messages according to the Open Sound Control (OSC) protocol";
     homepage = "https://sourceforge.net/projects/liblo";
     license = lib.licenses.gpl2;
