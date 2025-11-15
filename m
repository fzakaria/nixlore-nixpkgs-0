From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] praat: 6.4.25 -> 6.4.47
Date: Sat, 15 Nov 2025 02:52:44 +0000
Message-ID: <461797.patch.9b945deccaf7@nixpkgs.nixlore.dev>
In-Reply-To: <461797@nixpkgs.nixlore.dev>
References: <461797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461797/commits/9b945deccaf71c21876913c3fde39d4bec5cc801
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/praat/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/praat/package.nix b/pkgs/by-name/pr/praat/package.nix
index f29390a52b81..8b3ebd56dc86 100644
--- a/pkgs/by-name/pr/praat/package.nix
+++ b/pkgs/by-name/pr/praat/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "praat";
-  version = "6.4.25";
+  version = "6.4.47";
 
   src = fetchFromGitHub {
     owner = "praat";
-    repo = "praat";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-jTMXSVxhzaHF7zNr0/EWBDm3fIawTF4v6zuAcx/woeQ=";
+    repo = "praat.github.io";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g0y2iRSwxFZepfViGNvKFeNe6BOoY90aKiogqNZov7w=";
   };
 
   nativeBuildInputs = [
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    cp makefiles/makefile.defs.linux.pulse makefile.defs
+    cp makefiles/makefile.defs.linux.pulse-gcc makefile.defs
 
     runHook postConfigure
   '';
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Doing phonetics by computer";
     mainProgram = "praat";
     homepage = "https://www.fon.hum.uva.nl/praat/";
+    changelog = "https://github.com/praat/praat.github.io/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus; # Has some 3rd-party code in it though
     maintainers = with lib.maintainers; [ orivej ];
     platforms = lib.platforms.linux;
