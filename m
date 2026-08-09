From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] ingen: disable gui to drop ganv and gtkmm2 dependencies
Date: Sun, 09 Aug 2026 15:06:49 +0000
Message-ID: <550819.patch.be4be392138f@nixpkgs.nixlore.dev>
In-Reply-To: <550819@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819/commits/be4be392138fda8053f046b2dbc91519074fd0d1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both dependencies depend on the deprecated gtk2.

Tracking: https://github.com/NixOS/nixpkgs/issues/410814
---
 pkgs/by-name/in/ingen/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/ingen/package.nix b/pkgs/by-name/in/ingen/package.nix
index f4668ea2f31d..84d6abace175 100644
--- a/pkgs/by-name/in/ingen/package.nix
+++ b/pkgs/by-name/in/ingen/package.nix
@@ -4,9 +4,8 @@
   fetchFromGitLab,
   portaudio,
   boost,
-  ganv,
-  gtkmm2,
   libjack2,
+  libsigcxx,
   lilv,
   pkg-config,
   python3,
@@ -39,9 +38,8 @@ stdenv.mkDerivation {
 
   buildInputs = [
     boost
-    ganv
-    gtkmm2
     libjack2
+    libsigcxx
     lilv
     portaudio
     raul
@@ -52,8 +50,12 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
-  # lv2specgen.py is not packaged in lv2 but required to build docs
-  mesonFlags = [ "-Ddocs=disabled" ];
+  mesonFlags = [
+    # lv2specgen.py is not packaged in lv2 but required to build docs
+    (lib.mesonEnable "docs" false)
+    # Requires the deprecated gtk2 via ganv and gtkmm2
+    (lib.mesonEnable "gui" false)
+  ];
 
   pythonPath = [
     python3
@@ -62,7 +64,6 @@ stdenv.mkDerivation {
 
   postInstall = ''
     wrapPythonProgramsIn "$out/bin" "$out ''${pythonPath[*]}"
-    wrapProgram "$out/bin/ingen" --set INGEN_UI_PATH "$out/share/ingen/ingen_gui.ui"
   '';
 
   meta = {
