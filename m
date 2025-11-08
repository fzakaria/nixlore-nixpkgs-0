From: "Tobias Gruetzmacher" <tobias-git@23.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosage: 3.0 -> 3.2
Date: Sat, 08 Nov 2025 16:21:39 +0000
Message-ID: <459794.patch.667481e2837a@nixpkgs.nixlore.dev>
In-Reply-To: <459794@nixpkgs.nixlore.dev>
References: <459794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459794/commits/667481e2837a55e58f05402c1bb323ffb9db1597
X-GitHub-Login: TobiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosage/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/do/dosage/package.nix b/pkgs/by-name/do/dosage/package.nix
index 56a128f2246c..f83dc14dd98e 100644
--- a/pkgs/by-name/do/dosage/package.nix
+++ b/pkgs/by-name/do/dosage/package.nix
@@ -2,15 +2,16 @@
   lib,
   python3Packages,
   fetchPypi,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "dosage";
-  version = "3.0";
+  version = "3.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-mHV/U9Vqv7fSsLYNrCXckkJ1YpsccLd8HsJ78IwLX0Y=";
+    sha256 = "sha256-MHikoqbsQ2WkDi+S+1fhHuJy/cwzHu6PVy/JfALNJUI=";
   };
 
   pyproject = true;
@@ -24,21 +25,16 @@ python3Packages.buildPythonApplication rec {
   build-system = [ python3Packages.setuptools-scm ];
 
   dependencies = with python3Packages; [
-    colorama
+    brotli
     imagesize
     lxml
-    requests
-    six
     platformdirs
+    requests
+    rich
+    zstandard
   ];
 
-  disabledTests = [
-    # need network connect to api.github.com
-    "test_update_available"
-    "test_no_update_available"
-    "test_update_broken"
-    "test_current"
-  ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Comic strip downloader and archiver";
