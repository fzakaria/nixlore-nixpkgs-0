From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liblo: 0.35 -> 0.36
Date: Wed, 09 Dec 2026 03:06:27 +0000
Message-ID: <599679.patch.f8cb49ea7ddc@nixpkgs.nixlore.dev>
In-Reply-To: <599679@nixpkgs.nixlore.dev>
References: <599679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599679/commits/f8cb49ea7ddcc2eda02af43903cbca88fb52acac
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/li/liblo/package.nix | 33 ++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/liblo/package.nix b/pkgs/by-name/li/liblo/package.nix
index 341c1036f914..a74273120c07 100644
--- a/pkgs/by-name/li/liblo/package.nix
+++ b/pkgs/by-name/li/liblo/package.nix
@@ -1,31 +1,40 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   doxygen,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblo";
-  version = "0.35";
+  version = "0.36";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/liblo/liblo/${finalAttrs.version}/liblo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-msxPflok8zRy6azX5Am3vWgQpG8KHzz+7Ooi1g86rhM=";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "radarsat1";
+    repo = "liblo";
+    tag = finalAttrs.version;
+    hash = "sha256-qT8DOkSLXWQkTUGmtPRYa/9mOhfQtm/C+5WCouh+i9E=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     doxygen
   ];
 
-  doCheck = false; # fails 1 out of 3 tests
+  # The multicast test fails in the build sandbox.
+  configureFlags = [ "--disable-network-tests" ];
+  doCheck = true;
 
   meta = {
-    changelog = "https://liblo.sourceforge.net/NEWS.html";
-    description = "Lightweight library to handle the sending and receiving of messages according to the Open Sound Control (OSC) protocol";
-    homepage = "https://sourceforge.net/projects/liblo";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = with lib.platforms; linux ++ darwin;
+    description = "Lightweight library for Open Sound Control (OSC)";
+    homepage = "https://liblo.sourceforge.net/";
+    changelog = "https://github.com/radarsat1/liblo/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    platforms = with lib.platforms; unix ++ windows;
   };
 })
