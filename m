From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weasel: fix dependency conflict caused by typer-slim
Date: Sat, 29 Nov 2025 13:00:25 +0000
Message-ID: <466257.patch.6090e0cca462@nixpkgs.nixlore.dev>
In-Reply-To: <466257@nixpkgs.nixlore.dev>
References: <466257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466257/commits/6090e0cca4623c361395025077190266e791a5b7
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package python3Packages.spacy could not be build due to a conflict
between `typer` and `typer-slim`.

This originates from `weasel` requiring `typer-slim`, whole other
dependencies depend on `typer` - and both using the same namespace,
with the later providing more functionnalities.
---
 pkgs/development/python-modules/weasel/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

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
 
