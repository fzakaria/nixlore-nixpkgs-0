From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] git-latexdiff: use a more common order of attributes
Date: Thu, 20 Nov 2025 06:44:27 +0000
Message-ID: <463389.patch.19d17a403b68@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/19d17a403b6897e13c4f3b605ab885b00efa47ae
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-latexdiff/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index a092f005edf9..5afe2e663242 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -11,19 +11,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "git-latexdiff";
 
   src = fetchFromGitLab {
-    hash = "sha256-DMoGEbCBuqUGjbna3yDpD4WNTikPudYRD4Wy1pPG2mw=";
-    tag = finalAttrs.version;
     repo = "git-latexdiff";
     owner = "git-latexdiff";
+    tag = finalAttrs.version;
+    hash = "sha256-DMoGEbCBuqUGjbna3yDpD4WNTikPudYRD4Wy1pPG2mw=";
   };
 
-  buildInputs = [
-    git
-    bash
-  ];
-
-  dontBuild = true;
-
   patches = [ ./version-test.patch ];
 
   postPatch = ''
@@ -32,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs git-latexdiff
   '';
 
+  buildInputs = [
+    git
+    bash
+  ];
+
+  dontBuild = true;
+
   installPhase = ''
     mkdir -p $prefix/bin
     mv git-latexdiff $prefix/bin
