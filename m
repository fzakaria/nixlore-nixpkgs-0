From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firefox_decrypt: refactor package definitions for by-name
Date: Thu, 17 Jul 2025 14:17:50 +0000
Message-ID: <426117.patch.7d8ab6ed0eb9@nixpkgs.nixlore.dev>
In-Reply-To: <426117@nixpkgs.nixlore.dev>
References: <426117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426117/commits/7d8ab6ed0eb9d9591b2a9b15bd660cde5fe9f8f8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox_decrypt: fix version tag
---
 pkgs/by-name/fi/firefox_decrypt/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix
index 8b4a1464b743..bacdb7c77728 100644
--- a/pkgs/by-name/fi/firefox_decrypt/package.nix
+++ b/pkgs/by-name/fi/firefox_decrypt/package.nix
@@ -1,28 +1,25 @@
 {
   lib,
   fetchFromGitHub,
-  buildPythonApplication,
-  setuptools,
-  setuptools-scm,
-  wheel,
   nss,
   nix-update-script,
   stdenv,
+  python3Packages,
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "firefox_decrypt";
   version = "1.1.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "unode";
-    repo = pname;
-    tag = "${version}";
+    repo = "firefox_decrypt";
+    tag = version;
     hash = "sha256-HPjOUWusPXoSwwDvW32Uad4gFERvn79ee/WxeX6h3jY=";
   };
 
-  nativeBuildInputs = [
+  build-system = with python3Packages; [
     setuptools
     setuptools-scm
     wheel
@@ -37,12 +34,12 @@ buildPythonApplication rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/unode/firefox_decrypt";
     description = "Tool to extract passwords from profiles of Mozilla Firefox and derivates";
     mainProgram = "firefox_decrypt";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
       schnusch
       unode
     ];
