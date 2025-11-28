From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3.withPackages (ps: [ ps.spacy ])`
Date: Fri, 28 Nov 2025 07:04:56 +0000
Message-ID: <464762.c3588154912@nixpkgs.nixlore.dev>
In-Reply-To: <464762@nixpkgs.nixlore.dev>
References: <464762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464762#issuecomment-3588154912
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `weasel` is the only package depending on `typer-slim`, which causes the incompatibility.

Here is how I fixed my builds:
```diff
diff --git a/pkgs/development/python-modules/weasel/default.nix b/pkgs/development/python-modules/weasel/default.nix
index aedf6e86ea44..9b6a43ea243c 100644
--- a/pkgs/development/python-modules/weasel/default.nix
+++ b/pkgs/development/python-modules/weasel/default.nix
@@ -14,7 +14,7 @@
   requests,
   smart-open,
   srsly,
-  typer-slim,
+  typer,
   wasabi,
 
   # tests
@@ -35,6 +35,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  postPatch = ''
+    substituteInPlace setup.cfg requirements.txt \
+      --replace "typer-slim" "typer"
+  '';
+
   dependencies = [
     cloudpathlib
     confection
@@ -43,7 +48,7 @@ buildPythonPackage rec {
     requests
     smart-open
     srsly
-    typer-slim
+    typer
     wasabi
   ];
```
