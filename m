From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tadasets: fix tests
Date: Thu, 06 Aug 2026 21:52:45 +0000
Message-ID: <550005.patch.92666a1b00ad@nixpkgs.nixlore.dev>
In-Reply-To: <550005@nixpkgs.nixlore.dev>
References: <550005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550005/commits/92666a1b00ad720655f30352df1b7bf97f6ff730
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tadasets/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tadasets/default.nix b/pkgs/development/python-modules/tadasets/default.nix
index 98e6d8ec4154..183478d7c0bf 100644
--- a/pkgs/development/python-modules/tadasets/default.nix
+++ b/pkgs/development/python-modules/tadasets/default.nix
@@ -4,9 +4,10 @@
   fetchPypi,
   numpy,
   matplotlib,
-  pytest,
+  pytestCheckHook,
   setuptools,
   scipy,
+  scikit-learn,
 }:
 
 buildPythonPackage rec {
@@ -27,8 +28,9 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytest
+    pytestCheckHook
     scipy
+    scikit-learn
   ];
 
   meta = {
