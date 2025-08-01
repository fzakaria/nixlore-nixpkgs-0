From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] windows.mcfgthreads: 1.9.3 -> 2.1.1
Date: Fri, 01 Aug 2025 21:22:09 +0000
Message-ID: <430228.patch.9fe90d264eb3@nixpkgs.nixlore.dev>
In-Reply-To: <430228@nixpkgs.nixlore.dev>
References: <430228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430228/commits/9fe90d264eb3624a16e63c0db74b4927957d1127
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../windows/mcfgthreads/default.nix           | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 11ec8db38797..c407cf5b7e47 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -1,20 +1,25 @@
 {
   lib,
   stdenv,
+  writeScriptBin,
   fetchFromGitHub,
   meson,
   ninja,
 }:
-
-stdenv.mkDerivation rec {
+let
+  dllTool = writeScriptBin "dlltool" ''
+    ${stdenv.cc.targetPrefix}dlltool "$@"
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "mcfgthread";
-  version = "1.9.2";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "lhmouse";
     repo = "mcfgthread";
-    rev = "v${lib.versions.majorMinor version}-ga.${lib.versions.patch version}";
-    hash = "sha256-bB7ghhSqAqkyU1PLuVVJfkTYTtEU9f0CR1k+k+u3EgY=";
+    tag = "v${lib.versions.majorMinor finalAttrs.version}-ga.${lib.versions.patch finalAttrs.version}";
+    hash = "sha256-kEqS1+2CB/Ryor2WbI67KALnlTcD9oSFEdC6Av73roE=";
   };
 
   postPatch = ''
@@ -27,6 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    dllTool
     meson
     ninja
   ];
@@ -36,6 +42,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/lhmouse/mcfgthread/wiki";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ wegank ];
+    teams = [ lib.teams.windows ];
     platforms = lib.platforms.windows;
   };
-}
+})
