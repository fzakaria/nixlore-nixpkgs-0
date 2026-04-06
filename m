From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wsjtx: 2.7.0 -> 3.0.0
Date: Mon, 06 Apr 2026 02:14:35 +0000
Message-ID: <507145.patch.4bc2b4b300a7@nixpkgs.nixlore.dev>
In-Reply-To: <507145@nixpkgs.nixlore.dev>
References: <507145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507145/commits/4bc2b4b300a75a484a51b5f6c8925f085d645504
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtx/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtx/package.nix b/pkgs/by-name/ws/wsjtx/package.nix
index 81f9ab1e51f1..18bd3514c9ff 100644
--- a/pkgs/by-name/ws/wsjtx/package.nix
+++ b/pkgs/by-name/ws/wsjtx/package.nix
@@ -1,10 +1,11 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchFromGitHub,
   asciidoc,
   asciidoctor,
   cmake,
+  nix-update-script,
   gitUpdater,
   pkg-config,
   fftw,
@@ -20,12 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wsjtx";
-  version = "2.7.0";
+  version = "3.0.0";
 
-  src = fetchgit {
-    url = "https://git.code.sf.net/p/wsjt/wsjtx";
-    rev = "wsjtx-${finalAttrs.version}";
-    hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
+  src = fetchFromGitHub {
+    owner = "WSJTX";
+    repo = "wsjtx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZM46ouS4NyXP7wPsAxY7Uf2mn0CawRiRmqYkkS8yTAU=";
   };
 
   nativeBuildInputs = [
@@ -48,14 +50,17 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qtbase
     qt5.qtmultimedia
     qt5.qtserialport
+    qt5.qtwebsockets
     boost
   ];
 
   strictDeps = true;
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "wsjtx-";
-    ignoredVersions = "(-rc).*";
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9]\\.[0-9]\\.[0-9])$"
+    ];
   };
 
   meta = {
