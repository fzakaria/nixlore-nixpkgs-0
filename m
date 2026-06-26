From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.xstatic-jquery-file-upload: modernize
Date: Fri, 26 Jun 2026 12:56:40 +0000
Message-ID: <535639.patch.a6533c1309dd@nixpkgs.nixlore.dev>
In-Reply-To: <535639@nixpkgs.nixlore.dev>
References: <535639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535639/commits/a6533c1309dd99cf2099ed10b9d00e4fb3ddc50a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xstatic-jquery-file-upload/default.nix           | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix b/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
index 87a9fff9e16c..bb81bf3d75c0 100644
--- a/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery-file-upload/default.nix
@@ -6,15 +6,17 @@
   xstatic-jquery,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xstatic-jquery-file-upload";
   version = "10.31.0.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "XStatic-jQuery-File-Upload";
-    inherit version;
-    sha256 = "7d716f26aca14732c35c54f0ba6d38187600ab472fc98a91d972d12c5a70db27";
+    inherit (finalAttrs) version;
+    hash = "sha256-fXFvJqyhRzLDXFTwum04GHYAq0cvyYqR2XLRLFpw2yc=";
   };
 
   build-system = [ setuptools ];
@@ -24,10 +26,12 @@ buildPythonPackage rec {
 
   dependencies = [ xstatic-jquery ];
 
+  pythonImportsCheck = [ "xstatic.pkg.jquery_file_upload" ];
+
   meta = {
     homepage = "https://plugins.jquery.com/project/jQuery-File-Upload";
     description = "jquery-file-upload packaged static files for python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ makefu ];
   };
-}
+})
