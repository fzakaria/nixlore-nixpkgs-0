From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerd-font-patcher: move path fix to fixup phase
Date: Wed, 07 Oct 2026 14:55:30 +0000
Message-ID: <571352.patch.fb04a900f056@nixpkgs.nixlore.dev>
In-Reply-To: <571352@nixpkgs.nixlore.dev>
References: <571352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571352/commits/fb04a900f056c5a618538047cba0da3976f6870a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the path to the `glyphnames.json` file in the pre-fixup phase rather
than post-patch, and provide the full explicit path rather than a
relative path.
---
 pkgs/by-name/ne/nerd-font-patcher/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nerd-font-patcher/package.nix b/pkgs/by-name/ne/nerd-font-patcher/package.nix
index e338473924c7..f26d812555a2 100644
--- a/pkgs/by-name/ne/nerd-font-patcher/package.nix
+++ b/pkgs/by-name/ne/nerd-font-patcher/package.nix
@@ -21,10 +21,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   patches = [
     ./use-nix-paths.patch
   ];
-  postPatch = ''
-    substituteInPlace font-patcher \
-      --replace-fail "'glyphnames.json'" "'../share/glyphnames.json'"
-  '';
 
   dontBuild = true;
 
@@ -36,6 +32,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     cp -ra bin/scripts/name_parser $out/lib/
   '';
 
+  preFixup = ''
+    substituteInPlace "$out"/bin/nerd-font-patcher \
+        --replace-fail "'glyphnames.json'" "'$out/share/glyphnames.json'"
+  '';
+
   meta = {
     description = "Font patcher to generate Nerd font";
     mainProgram = "nerd-font-patcher";
