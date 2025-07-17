From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hovercraft: refactor package definitions
Date: Thu, 17 Jul 2025 14:43:57 +0000
Message-ID: <426119.patch.611b8218e44f@nixpkgs.nixlore.dev>
In-Reply-To: <426119@nixpkgs.nixlore.dev>
References: <426119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426119/commits/611b8218e44f04b49a3429bcaa99c7ac2414a7ac
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hovercraft/package.nix | 31 ++++++++++----------------
 1 file changed, 12 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ho/hovercraft/package.nix b/pkgs/by-name/ho/hovercraft/package.nix
index a9c882443d0f..6d25cddf4c03 100644
--- a/pkgs/by-name/ho/hovercraft/package.nix
+++ b/pkgs/by-name/ho/hovercraft/package.nix
@@ -1,33 +1,26 @@
 {
   lib,
-  buildPythonApplication,
-  isPy3k,
   fetchFromGitHub,
-  manuel,
-  setuptools,
-  docutils,
-  lxml,
-  svg-path,
-  pygments,
-  watchdog,
+  python3Packages,
   fetchpatch,
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "hovercraft";
   version = "2.7";
   format = "setuptools";
-  disabled = !isPy3k;
+  disabled = !python3Packages.isPy3k;
 
   src = fetchFromGitHub {
     owner = "regebro";
     repo = "hovercraft";
-    rev = version;
-    sha256 = "0k0gjlqjz424rymcfdjpj6a71ppblfls5f8y2hd800d1as4im8az";
+    tag = version;
+    hash = "sha256-X6EaiVahAYAaFB65oqmj695wlJFXNseqz0SQLzGVD0w=";
   };
 
-  nativeCheckInputs = [ manuel ];
-  propagatedBuildInputs = [
+  nativeCheckInputs = with python3Packages; [ manuel ];
+
+  dependencies = with python3Packages; [
     setuptools
     docutils
     lxml
@@ -39,15 +32,15 @@ buildPythonApplication rec {
     (fetchpatch {
       name = "fix tests with pygments 2.14";
       url = "https://sources.debian.org/data/main/h/hovercraft/2.7-5/debian/patches/0003-Fix-tests-with-pygments-2.14.patch";
-      sha256 = "sha256-qz4Kp4MxlS3KPKRB5/VESCI++66U9q6cjQ0cHy3QjTc=";
+      hash = "sha256-qz4Kp4MxlS3KPKRB5/VESCI++66U9q6cjQ0cHy3QjTc=";
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Makes impress.js presentations from reStructuredText";
     mainProgram = "hovercraft";
     homepage = "https://github.com/regebro/hovercraft";
-    license = licenses.mit;
-    maintainers = with maintainers; [ makefu ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ makefu ];
   };
 }
