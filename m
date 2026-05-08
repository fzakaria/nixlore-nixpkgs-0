From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffsubsync: switch to python3Packages set, fix formatting
Date: Fri, 08 May 2026 14:43:41 +0000
Message-ID: <518092.patch.61a321f9a754@nixpkgs.nixlore.dev>
In-Reply-To: <518092@nixpkgs.nixlore.dev>
References: <518092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518092/commits/61a321f9a754409b93a2702bb53fb06cd8f51e7e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffsubsync/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
index d68121e4b43a..2402f6305ca6 100644
--- a/pkgs/by-name/ff/ffsubsync/package.nix
+++ b/pkgs/by-name/ff/ffsubsync/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   ffmpeg,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ffsubsync";
   version = "0.4.31";
   pyproject = true;
@@ -17,9 +17,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-j9E4h2de2EOtYpuxKFbPOxZ5FBRO0EkbZhJdx5RiPn8=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [
+    setuptools
+  ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     auditok
     charset-normalizer
     faust-cchardet
@@ -36,9 +38,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     webrtcvad
   ];
 
-  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "ffsubsync" ];
+  pythonImportsCheck = [
+    "ffsubsync"
+  ];
 
   makeWrapperArgs = [
     "--prefix"
