From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.librosa: use finalAttrs
Date: Sat, 28 Feb 2026 08:17:28 +0000
Message-ID: <495131.patch.f8b6f3203366@nixpkgs.nixlore.dev>
In-Reply-To: <495131@nixpkgs.nixlore.dev>
References: <495131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495131/commits/f8b6f3203366dc605474c9d9a1bf692e8a5fdfb1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 569d6c6902f1..ed9d3d79faa6 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -36,7 +36,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "librosa";
   version = "0.11.0";
   pyproject = true;
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "librosa";
     repo = "librosa";
-    tag = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true; # for test data
     hash = "sha256-T58J/Gi3tHzelr4enbYJi1KmO46QxE5Zlhkc0+EgvRg=";
   };
@@ -89,7 +89,7 @@ buildPythonPackage rec {
     samplerate
     writableTmpDirAsHomeHook
   ]
-  ++ optional-dependencies.matplotlib;
+  ++ finalAttrs.passthru.optional-dependencies.matplotlib;
 
   disabledTests = [
     # requires network access
@@ -132,8 +132,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for audio and music analysis";
     homepage = "https://github.com/librosa/librosa";
-    changelog = "https://github.com/librosa/librosa/releases/tag/${version}";
+    changelog = "https://github.com/librosa/librosa/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ carlthome ];
   };
-}
+})
