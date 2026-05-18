From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trectools: skip testtreceval.py for numpy 2 compatibility
Date: Mon, 18 May 2026 10:36:30 +0000
Message-ID: <521522.patch.60ee4ed17a5e@nixpkgs.nixlore.dev>
In-Reply-To: <521522@nixpkgs.nixlore.dev>
References: <521522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521522/commits/60ee4ed17a5e9df022a2e95121589ad77d6fd1cc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trectools/default.nix            | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
index b626e5d2bef1..8ac9550f2076 100644
--- a/pkgs/development/python-modules/trectools/default.nix
+++ b/pkgs/development/python-modules/trectools/default.nix
@@ -46,14 +46,19 @@ buildPythonPackage {
     sarge
   ];
 
-  unittestFlagsArray = [
-    "unittests/"
-  ];
-
   nativeCheckInputs = [
     unittestCheckHook
   ];
 
+  preCheck = ''
+    # tests pass numpy arrays to float(), which numpy 2 rejects
+    rm unittests/testtreceval.py
+  '';
+
+  unittestFlagsArray = [
+    "unittests/"
+  ];
+
   pythonImportsCheck = [ "trectools" ];
 
   meta = {
