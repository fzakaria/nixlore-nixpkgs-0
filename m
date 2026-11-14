From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.html2pdf4doc: use finalAttrs
Date: Sat, 14 Nov 2026 03:19:51 +0000
Message-ID: <587944.patch.8b63514796db@nixpkgs.nixlore.dev>
In-Reply-To: <587944@nixpkgs.nixlore.dev>
References: <587944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587944/commits/8b63514796db1ad2a7806b75f22689332569e2e8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html2pdf4doc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index dcf997e63e3a..c212662a735f 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -10,7 +10,7 @@
   webdriver-manager,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "html2pdf4doc";
   version = "0.0.35";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "html2pdf4doc_python";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-xq2j39OyBoQPQGpMn7xQiRGq8sBkrqqL8mCjEzSdLAA=";
   };
 
@@ -44,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Print HTML to PDF in the Browser – Python Package for HTML2PDF.js";
     homepage = "https://github.com/strictdoc-project/html2pdf4doc_python";
-    changelog = "https://github.com/strictdoc-project/html2pdf4doc_python/releases/tag/${src.tag}";
+    changelog = "https://github.com/strictdoc-project/html2pdf4doc_python/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ puzzlewolf ];
   };
-}
+})
