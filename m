From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.trectools: use unittestFlags and pythonRemoveDeps
Date: Sun, 30 Aug 2026 12:39:25 +0000
Message-ID: <558006.patch.c68bb797cd1f@nixpkgs.nixlore.dev>
In-Reply-To: <558006@nixpkgs.nixlore.dev>
References: <558006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558006/commits/c68bb797cd1ff1ab79484837232e01a440ac97d2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trectools/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
index f7e874b777f9..97f45327bc25 100644
--- a/pkgs/development/python-modules/trectools/default.nix
+++ b/pkgs/development/python-modules/trectools/default.nix
@@ -30,11 +30,6 @@ buildPythonPackage {
     hash = "sha256-p8BvLO+rD/l+ATE4+u3I6k25R1RVKlk2dn+RLQZTLDs=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "bs4 >= 0.0.0.1" "beautifulsoup4 >= 4.11.1"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
@@ -48,6 +43,8 @@ buildPythonPackage {
     sarge
   ];
 
+  pythonRemoveDeps = [ "bs4" ];
+
   nativeCheckInputs = [
     unittestCheckHook
   ];
@@ -57,7 +54,7 @@ buildPythonPackage {
     rm unittests/testtreceval.py
   '';
 
-  unittestFlagsArray = [
+  unittestFlags = [
     "unittests/"
   ];
 
