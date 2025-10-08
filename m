From: "Erina Init" <erina@mail.ustc.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hol: update to kananaskis-14 -> trindemossen-2
Date: Wed, 08 Oct 2025 12:56:52 +0000
Message-ID: <449915.patch.d6b84e45fccd@nixpkgs.nixlore.dev>
In-Reply-To: <449915@nixpkgs.nixlore.dev>
References: <449915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449915/commits/d6b84e45fccdde11025df255c1c6eb3631c856a4
X-GitHub-Login: 2403772980ygy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hol/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
index aa3b75810fec..ba7b39e6540f 100644
--- a/pkgs/by-name/ho/hol/package.nix
+++ b/pkgs/by-name/ho/hol/package.nix
@@ -11,10 +11,10 @@
 
 let
   pname = "hol4";
-  vnum = "14";
+  vnum = "2";
 
-  version = "k.${vnum}";
-  longVersion = "kananaskis-${vnum}";
+  version = "t.${vnum}";
+  longVersion = "trindemossen-${vnum}";
   holsubdir = "hol-${longVersion}";
   kernelFlag = if experimentalKernel then "--expk" else "--stdknl";
 
@@ -29,8 +29,8 @@ stdenv.mkDerivation {
   name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
-    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
+    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/trindemossen-2/hol-trindemossen-2.tar.gz";
+    sha256 = "sha256-Ciy6IaB7LqwKlZOnEw1H1IcVoSL/bfbQxoWPcZD3H3w=";
   };
 
   buildInputs = [
@@ -57,8 +57,10 @@ stdenv.mkDerivation {
     cd ${holsubdir}
 
     substituteInPlace tools/Holmake/Holmake_types.sml \
-      --replace "\"/bin/" "\"" \
+      --replace "\"/bin/unquote" "\"unquote"
 
+    substituteInPlace tools/editor-modes/emacs/hol-mode.src \
+      --replace "/tools/yasnippets" "/tools/editor-modes/emacs/yasnippets"
 
     for f in tools/buildutils.sml help/src-sml/DOT;
     do
