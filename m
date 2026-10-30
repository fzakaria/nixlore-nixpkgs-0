From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.fastdownload: 0.0.7 -> 0.0.8
Date: Fri, 30 Oct 2026 09:01:54 +0000
Message-ID: <580874.patch.11c22d933914@nixpkgs.nixlore.dev>
In-Reply-To: <580874@nixpkgs.nixlore.dev>
References: <580874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580874/commits/11c22d9339148a01bd8f55fb952112107f16eb79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastai/fastdownload/releases/tag/0.0.8
---
 .../python-modules/fastdownload/default.nix   | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/fastdownload/default.nix b/pkgs/development/python-modules/fastdownload/default.nix
index cc708867759f..80bce068c88d 100644
--- a/pkgs/development/python-modules/fastdownload/default.nix
+++ b/pkgs/development/python-modules/fastdownload/default.nix
@@ -13,27 +13,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastdownload";
-  version = "0.0.7";
+  version = "0.0.8";
   pyproject = true;
-  __structuredAttrs = true;
 
-  # No tag for 0.0.7 on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-IFB+246JQGofvXd15uKj2BpN1jPdUGsOnPDhYT6DHWo=";
+    hash = "sha256-euYXbi45feiiV2TUvhswTJu+gV582f82hW98uph0s/c=";
   };
 
-  # pkg_resources used to come with setuptools but was removed
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \
-        "from pkg_resources import parse_version" \
-        "from packaging.version import parse as parse_version"
-  '';
-
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     fastprogress
@@ -48,6 +36,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Easily download, verify, and extract archives";
     homepage = "https://github.com/fastai/fastdownload";
+    changelog = "https://github.com/fastai/fastdownload/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rxiao ];
   };
