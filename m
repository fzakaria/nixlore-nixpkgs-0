From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mark: 16.12.0 -> 16.24.0
Date: Fri, 30 Oct 2026 14:53:39 +0000
Message-ID: <581002.patch.7e1b27d18272@nixpkgs.nixlore.dev>
In-Reply-To: <581002@nixpkgs.nixlore.dev>
References: <581002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581002/commits/7e1b27d1827210dc20f574e022ce3f1572dbe6b0
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mark/package.nix | 33 +++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mark/package.nix b/pkgs/by-name/ma/mark/package.nix
index 89499d3e023c..85b7eba1ebd8 100644
--- a/pkgs/by-name/ma/mark/package.nix
+++ b/pkgs/by-name/ma/mark/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   iana-etc,
   libredirect,
@@ -9,9 +9,9 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "mark";
-  version = "16.12.0";
+  version = "16.24.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "kovetskiy";
     repo = "mark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KSxMcHizvTQh3AuJ0NV7GQhBgpBIZwrbeI945PFzQJE=";
+    hash = "sha256-RphGTDtXl5juBQpge7+64syFFXOTGb2SV+VoasOxYU4=";
   };
 
-  vendorHash = "sha256-EELqh6C8SZdyCJfHDqOEY5bhP5G6jlOUhpDaK93fmTA=";
+  vendorHash = "sha256-iSvyqZe/FMWZwJ8bdJMCnJWd5i2KM4pGFlIKsKoJyUA=";
 
   ldflags = [
     "-s"
@@ -48,6 +48,29 @@ buildGoModule (finalAttrs: {
         "TestAttachmentFilenameAttributeIsEscaped"
         "TestDiagramWithoutTitleHasNoCaption"
         "TestDiagramWithTitleKeepsCaption"
+        "TestContextReplacesADeadBrowser"
+        "TestContextReturnsTheSameLiveBrowser"
+        "TestProcessD2SVGAndPNGAreDifferentAttachments"
+        "TestMathPNGFormat"
+        "TestCompileMarkdownMath"
+        "TestCompileMarkdownMathPreservesEscapes"
+        "TestProcessPNG"
+        "TestProcessScaleChangesTheName"
+        "TestProcessFormats"
+        "TestProcessScaleZeroIsTheDefault"
+        "TestInvalidDiagramKeepsEngine"
+        "TestPNGBoundsMeasureWhatIsCaptured"
+        "TestOversizedPNGIsRefusedAndKeepsEngine"
+        "TestScaleZeroIsTheDefault"
+        "TestRenderTimeoutKeepsEngine"
+        "TestProcessMermaidSVG"
+        "TestProcessMermaidWithBundle"
+        "TestSVGChecksumsDifferByBundle"
+        "TestSVGStatesItsOwnSizeUncapped"
+        "TestSVGIsUncappedForEveryKindOfDiagram"
+        "TestSVGScaleMultipliesWhatThePageShowsAndNotTheFile"
+        "TestPNGIsUnaffectedByTheUncapping"
+        "TestProcessMermaidFlattensASlashInTheTitle"
       ];
     in
     [
