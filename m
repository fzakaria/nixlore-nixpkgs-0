From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansel: 0-unstable-2026-06-13 -> 0-unstable-2026-10-30
Date: Sun, 01 Nov 2026 00:08:18 +0000
Message-ID: <581597.patch.1a557c400d6c@nixpkgs.nixlore.dev>
In-Reply-To: <581597@nixpkgs.nixlore.dev>
References: <581597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581597/commits/1a557c400d6c3f0b20f9793260669c5572077494
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gio-unix headers are now required to build
---
 pkgs/by-name/an/ansel/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 412d2121aa49..8fa03f261c32 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -81,13 +81,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-06-13";
+  version = "0-unstable-2026-10-30";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "2a9850bdc393d88f799b2cb3d80f22757d467d3e";
-    hash = "sha256-hCleHtaqH9dRHDtOVuKN16L1jPMeYJbr4qSwVPLIgL8=";
+    rev = "11fe9d529a18ff4f23c440939f53593eb74212b1";
+    hash = "sha256-REOmcSQ5RpeBpkwk6Z4Rgul6OMELf4+bpAhZGSwr4w4=";
     fetchSubmodules = true;
   };
 
@@ -163,6 +163,11 @@ stdenv.mkDerivation {
     x265
   ];
 
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail "target_include_directories(ansel_deps INTERFACE" "target_include_directories(ansel_deps INTERFACE ${glib.dev}/include/gio-unix-2.0/"
+  '';
+
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix LD_LIBRARY_PATH ":" "$out/lib/ansel"
