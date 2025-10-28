From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.paddlex: remove pythonRemoveDeps
Date: Tue, 28 Oct 2025 00:05:49 +0000
Message-ID: <456329.patch.a8828b138d76@nixpkgs.nixlore.dev>
In-Reply-To: <456329@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329/commits/a8828b138d7699757f5113166a5a6d8337beb43e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlex/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index 041c05eb0bed..10c9d21b0a6f 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -19,6 +19,8 @@
   ujson,
   distutils,
   huggingface-hub,
+  modelscope,
+  aistudio-sdk,
   nix-update-script,
 }:
 
@@ -63,11 +65,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRemoveDeps = [
-    # unpackaged
-    "aistudio-sdk"
-    "modelscope"
-  ];
   pythonRelaxDeps = [
     "numpy"
     "pandas"
@@ -91,6 +88,8 @@ buildPythonPackage rec {
     ujson
     gputil
     huggingface-hub
+    modelscope
+    aistudio-sdk
   ];
 
   passthru.updateScript = nix-update-script { };
