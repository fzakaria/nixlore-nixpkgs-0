From: =?utf-8?q?Magnus_Gro=C3=9F?= <magnus@mggross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xarcan: 0-unstable-2024-08-26 -> 0.7.1
Date: Sat, 27 Dec 2025 10:52:39 +0000
Message-ID: <474538.patch.8b67122f8cde@nixpkgs.nixlore.dev>
In-Reply-To: <474538@nixpkgs.nixlore.dev>
References: <474538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474538/commits/8b67122f8cde6c00f1eba37f74137c8297b68a35
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xarcan/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index aac2c8fb916e..a1449a8f6d47 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
   arcan,
   audit,
   dbus,
@@ -40,15 +40,16 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation (finalPackages: {
+stdenv.mkDerivation (finalPackages: rec {
   pname = "xarcan";
-  version = "0-unstable-2024-08-26";
+  version = "0.7.1";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "letoram";
     repo = "xarcan";
-    rev = "5672116f627de492fb4df0b33d36b78041cd3931";
-    hash = "sha256-xZX6uLs/H/wONKrUnYxSynHK7CL7FDfzWvSjtXxT8es=";
+    tag = version;
+    hash = "sha256-j20Wz/Ae4QTincAPgMoj19EfKAPxIGm0Jgmi4sUR88o=";
   };
 
   nativeBuildInputs = [
@@ -114,7 +115,7 @@ stdenv.mkDerivation (finalPackages: {
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
-    homepage = "https://github.com/letoram/letoram";
+    homepage = "https://codeberg.org/letoram/xarcan";
     description = "Patched Xserver that bridges connections to Arcan";
     mainProgram = "Xarcan";
     longDescription = ''
