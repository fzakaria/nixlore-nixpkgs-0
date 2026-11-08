From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rexi: 1.2.0 -> 1.2.1-unstable-2026-06-23
Date: Sun, 08 Nov 2026 22:53:41 +0000
Message-ID: <585165.patch.05fe7c6153e8@nixpkgs.nixlore.dev>
In-Reply-To: <585165@nixpkgs.nixlore.dev>
References: <585165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585165/commits/05fe7c6153e8dd21081898fda24012f8f75e4e6f
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rexi/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rexi/package.nix b/pkgs/by-name/re/rexi/package.nix
index e4ba6e7c3cd3..c3ec68b88149 100644
--- a/pkgs/by-name/re/rexi/package.nix
+++ b/pkgs/by-name/re/rexi/package.nix
@@ -6,14 +6,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rexi";
-  version = "1.2.0";
+  version = "1.2.1-unstable-2026-06-23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "royreznik";
     repo = "rexi";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-tag2/QTM6tDCU3qr4e1GqRYAZgpvEgtA+FtR4P7WdiU=";
+    #tag = "v${finalAttrs.version}";
+    # https://github.com/royreznik/rexi/pull/38
+    rev = "d7f5793e57e522b02cbb69dc5da567587fcf3cab";
+    hash = "sha256-RVY239SyQadbxtyyw4guzE2Q7a1Oxu5C4XBv0H3wd3E=";
   };
 
   # AttributeError: 'Static' object has no attribute 'renderable'.
@@ -32,6 +34,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     colorama
     typer
     textual
+    click
   ];
 
   nativeCheckInputs = with python3Packages; [
@@ -43,6 +46,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "textual"
     "typer"
+    "click"
   ];
 
   meta = {
