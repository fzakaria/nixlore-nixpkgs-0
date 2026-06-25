From: "Joachim Friedrich" <49515773+F-Joachim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctor.asciidoctor-vscode: 3.4.2 -> 3.4.5
Date: Thu, 25 Jun 2026 14:04:39 +0000
Message-ID: <535287.patch.85c816b9c663@nixpkgs.nixlore.dev>
In-Reply-To: <535287@nixpkgs.nixlore.dev>
References: <535287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535287/commits/85c816b9c66309cfa4ef10559d29beac9cd8d5ab
X-GitHub-Login: F-Joachim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../commands-abspath.patch                     | 18 ++++++++----------
 .../asciidoctor.asciidoctor-vscode/default.nix |  4 ++--
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/commands-abspath.patch b/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/commands-abspath.patch
index fc3b7fd177eb..f8e24a309940 100644
--- a/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/commands-abspath.patch
+++ b/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/commands-abspath.patch
@@ -1,13 +1,11 @@
-diff --git a/package.json b/package.json
-index 7ab70e8..2ebe541 100644
 --- a/package.json
 +++ b/package.json
 @@ -437,7 +437,7 @@
- 					},
- 					"asciidoc.asciidoctorpdf_command": {
- 						"type": "string",
--						"default": "asciidoctor-pdf",
-+						"default": "@ASCIIDOCTOR_PDF_BIN@",
- 						"markdownDescription": "%asciidoc.asciidoctorpdf_command.desc%",
- 						"markdownDeprecationMessage": "%asciidoc.asciidoctorpdf_command.deprecationMessage%",
- 						"scope": "resource"
+           },
+           "asciidoc.asciidoctorpdf_command": {
+             "type": "string",
+-            "default": "asciidoctor-pdf",
++            "default": "@ASCIIDOCTOR_PDF_BIN@",
+             "markdownDescription": "%asciidoc.asciidoctorpdf_command.desc%",
+             "markdownDeprecationMessage": "%asciidoc.asciidoctorpdf_command.deprecationMessage%",
+             "scope": "resource"
diff --git a/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/default.nix
index 3f7dabf2e256..19205609d398 100644
--- a/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/asciidoctor.asciidoctor-vscode/default.nix
@@ -8,8 +8,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "asciidoctor-vscode";
     publisher = "asciidoctor";
-    version = "3.4.2";
-    hash = "sha256-HG3y7999xeE1erQZCnBgUPj/aC0Kwyn20PEZR9gKrxY=";
+    version = "3.4.5";
+    hash = "sha256-X7njFSqfb45l6ZTr7GDS3At6DMHyvBT41JoghOeVjwI=";
   };
 
   patches = [
