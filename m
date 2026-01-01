From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3.pkgs.aistudio-sdk: explain better implicit dependencies
Date: Thu, 01 Jan 2026 08:08:42 +0000
Message-ID: <475820.patch.e9f265143301@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820/commits/e9f26514330159e5f5be1e12976fd27d826837ef
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aistudio-sdk/default.nix        | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aistudio-sdk/default.nix b/pkgs/development/python-modules/aistudio-sdk/default.nix
index 5d55607efa26..0afe06b3f4fb 100644
--- a/pkgs/development/python-modules/aistudio-sdk/default.nix
+++ b/pkgs/development/python-modules/aistudio-sdk/default.nix
@@ -3,11 +3,11 @@
   buildPythonPackage,
   fetchPypi,
   bce-python-sdk,
-  click,
-  prettytable,
-  psutil,
   requests,
   tqdm,
+  psutil,
+  click,
+  prettytable,
 }:
 
 let
@@ -30,11 +30,13 @@ buildPythonPackage {
 
   dependencies = [
     bce-python-sdk
-    click
-    prettytable
-    psutil
     requests
     tqdm
+    # Implicit dependency for file_download.py
+    psutil
+    # `aistudio` binary dependencies
+    click
+    prettytable
   ];
 
   pythonImportsCheck = [ "aistudio_sdk" ];
