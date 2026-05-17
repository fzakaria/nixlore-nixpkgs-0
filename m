From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pdf-parser: 0.7.10 -> 0.7.14
Date: Sun, 17 May 2026 15:41:41 +0000
Message-ID: <521280.patch.4b677f0f8a57@nixpkgs.nixlore.dev>
In-Reply-To: <521280@nixpkgs.nixlore.dev>
References: <521280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521280/commits/4b677f0f8a575b3efd238cda187ade0834d46a55
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf-parser/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pd/pdf-parser/package.nix b/pkgs/by-name/pd/pdf-parser/package.nix
index 88988e1a92b9..cbaef6437fbc 100644
--- a/pkgs/by-name/pd/pdf-parser/package.nix
+++ b/pkgs/by-name/pd/pdf-parser/package.nix
@@ -7,22 +7,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pdf-parser";
-  version = "0.7.10";
+  version = "0.7.14";
   pyproject = false;
 
   src = fetchzip {
     url = "https://didierstevens.com/files/software/pdf-parser_V${
       lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }.zip";
-    hash = "sha256-RhgEGue3RcALjLXKOnnXyx/0subXHNuXfDg8hbO3VDg=";
+    hash = "sha256-oAmTzkBxwrXXSSimaN1Uo4wP+7ySrmyJNb9jD2uWglA=";
   };
 
   postPatch = ''
     # quote regular expressions correctly
     substituteInPlace pdf-parser.py \
-      --replace-fail \
-        "re.sub('" \
-        "re.sub(r'" \
       --replace-fail \
         "re.match('" \
         "re.match(r'"
