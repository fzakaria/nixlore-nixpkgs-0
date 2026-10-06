From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-scheduler-hook: 0.8.0 -> 0.11.0
Date: Tue, 06 Oct 2026 19:44:04 +0000
Message-ID: <571000.patch.170f7beb45ee@nixpkgs.nixlore.dev>
In-Reply-To: <571000@nixpkgs.nixlore.dev>
References: <571000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571000/commits/170f7beb45ee3f47fbaa73f9535a75bf891853aa
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ni/nix-scheduler-hook/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
index 8cb88e08183a..155911b52c9e 100644
--- a/pkgs/by-name/ni/nix-scheduler-hook/package.nix
+++ b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
@@ -34,17 +34,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "nix-scheduler-hook";
-  version = "0.8.0";
+  version = "0.11.0";
 
   src = fetchFromCodeberg {
     owner = "lisanna";
     repo = "nix-scheduler-hook";
     tag = "v${version}";
-    hash = "sha256-QMenfkNvn6bBGdu+d6i533/CkHNS7Tmr40cgl/ks5dk=";
+    hash = "sha256-IyObnqwCUqD6QqfoBRrjmxmmqikKCoEHK/VtOv8bJ5w=";
   };
 
-  sourceRoot = "source/src";
-
   nativeBuildInputs = [
     meson
     cmake
@@ -70,7 +68,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    mv nsh $out/bin
+    mv src/nsh $out/bin
     mkdir -p $out/lib
     shopt -s extglob
     mv subprojects/restclient-cpp/librestclient_cpp.so!(*p) $out/lib
@@ -84,7 +82,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Nix build hook that forwards builds to job schedulers";
-    homepage = "https://github.com/lisanna-dettwyler/nix-scheduler-hook";
+    homepage = "https://codeberg.org/lisanna/nix-scheduler-hook";
     license = lib.licenses.lgpl21;
     mainProgram = "nsh";
     maintainers = with lib.maintainers; [ lisanna-dettwyler ];
