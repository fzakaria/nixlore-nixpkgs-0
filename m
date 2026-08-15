From: "emanuel" <134736553+EmanuelM153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-adventure: 1.20 -> 1.22
Date: Sat, 15 Aug 2026 16:48:37 +0000
Message-ID: <553033.patch.8742e4d1094a@nixpkgs.nixlore.dev>
In-Reply-To: <553033@nixpkgs.nixlore.dev>
References: <553033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553033/commits/8742e4d1094ab1f80edbd68175713840436af190
X-GitHub-Login: EmanuelM153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/esr/open-adventure/-/raw/master/NEWS.adoc

Nix changes
- Added automatic package updates with nix-update-script
- Moved pyyaml from buildInputs to nativeBuildInputs
---
 pkgs/by-name/op/open-adventure/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/open-adventure/package.nix b/pkgs/by-name/op/open-adventure/package.nix
index 76b23b9ac12e..2f35c22f2d57 100644
--- a/pkgs/by-name/op/open-adventure/package.nix
+++ b/pkgs/by-name/op/open-adventure/package.nix
@@ -8,26 +8,27 @@
   cppcheck,
   coreutils,
   asciidoctor,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-adventure";
-  version = "1.20";
+  version = "1.22";
   src = fetchFromGitLab {
     owner = "esr";
     repo = "open-adventure";
     tag = finalAttrs.version;
-    hash = "sha256-xbsMz99CNLhpM6BSJVcRzxPB6tUYfPy/3Z+8BKt8b1E=";
+    hash = "sha256-mms4mSnJnXirnzw2UtIsnqejS2iyoNGQ5k1Ghvn2Ajc=";
   };
 
   nativeBuildInputs = [
     python3Packages.python
+    python3Packages.pyyaml
     pkg-config
     asciidoctor
   ];
 
   buildInputs = [
-    python3Packages.pyyaml
     libedit
   ];
 
@@ -40,10 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs --build make_dungeon.py
-
-    # https://gitlab.com/esr/open-adventure/-/issues/70
-    substituteInPlace Makefile --replace-fail "--template " "--template="
-
     substituteInPlace tests/tapview --replace-fail "/bin/echo" ${lib.getExe' coreutils "echo"}
   '';
 
@@ -63,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Forward-port of the Crowther/Woods Adventure 2.5 game from 1995";
     longDescription = ''
