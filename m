From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] owocr: 1.22.8 -> 1.26.3
Date: Tue, 20 Jan 2026 01:07:57 +0000
Message-ID: <481819.patch.4aa394558334@nixpkgs.nixlore.dev>
In-Reply-To: <481819@nixpkgs.nixlore.dev>
References: <481819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481819/commits/4aa3945583345508737dbcce3dbf37def3263c83
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owocr/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ow/owocr/package.nix b/pkgs/by-name/ow/owocr/package.nix
index 8b57199c3ab5..c05a5605c9ca 100644
--- a/pkgs/by-name/ow/owocr/package.nix
+++ b/pkgs/by-name/ow/owocr/package.nix
@@ -3,18 +3,26 @@
   python3Packages,
   fetchFromGitHub,
 }:
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "owocr";
-  version = "1.22.8";
+  version = "1.26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AuroraWright";
     repo = "owocr";
-    rev = "9b9c8b1b4f12a592877a66d727eb25a30462c177"; # no tags
-    hash = "sha256-N9XbuoUbb1qxp/dFacpuDErh01oWmKRdTon3OvLaMfc=";
+    tag = finalAttrs.version;
+    hash = "sha256-/eee0uOWZgjHKhN3Ie75qxXqlSH1Fm3ipDYkvyIK5LM=";
   };
 
+  # we use pystray directly to avoid making a new package
+  # that only carries a single patch for windows double click support.
+  # pythonRelaxDeps was not successful in patching
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "pystrayfix>=0.19.8" "pystray"
+  '';
+
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
@@ -40,6 +48,8 @@ python3Packages.buildPythonApplication {
     manga-ocr
     rapidocr
     requests # winRT OCR
+    python3Packages.obsws-python
+    python3Packages.pystray
     python3Packages.pynputfix
     curl-cffi
     pygobject3
@@ -55,4 +65,4 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
-}
+})
