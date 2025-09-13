From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: drop things the c3d2 is no longer using
Date: Sat, 13 Sep 2025 10:49:19 +0000
Message-ID: <442588.patch.47110e3dcf54@nixpkgs.nixlore.dev>
In-Reply-To: <442588@nixpkgs.nixlore.dev>
References: <442588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442588/commits/47110e3dcf54b36bf2f886be091cc51061f5281b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/codecserver/default.nix       | 1 -
 pkgs/by-name/cs/csdr/package.nix                      | 1 -
 pkgs/by-name/di/digiham/package.nix                   | 1 -
 pkgs/by-name/dr/drone-runner-ssh/package.nix          | 1 -
 pkgs/by-name/m1/m17-cxx-demod/package.nix             | 1 -
 pkgs/by-name/op/openipmi/package.nix                  | 1 -
 pkgs/by-name/wa/wander/package.nix                    | 1 -
 pkgs/development/python-modules/napalm/default.nix    | 1 -
 pkgs/development/python-modules/pycsdr/default.nix    | 1 -
 pkgs/development/python-modules/pydigiham/default.nix | 1 -
 10 files changed, 10 deletions(-)

diff --git a/pkgs/applications/audio/codecserver/default.nix b/pkgs/applications/audio/codecserver/default.nix
index 2a632dc47319..231e9619a33a 100644
--- a/pkgs/applications/audio/codecserver/default.nix
+++ b/pkgs/applications/audio/codecserver/default.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
     description = "Modular audio codec server";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
-    teams = [ teams.c3d2 ];
     mainProgram = "codecserver";
   };
 }
diff --git a/pkgs/by-name/cs/csdr/package.nix b/pkgs/by-name/cs/csdr/package.nix
index 9e581fa2c077..a5c5d6a7ea5d 100644
--- a/pkgs/by-name/cs/csdr/package.nix
+++ b/pkgs/by-name/cs/csdr/package.nix
@@ -48,6 +48,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
-    teams = [ teams.c3d2 ];
   };
 }
diff --git a/pkgs/by-name/di/digiham/package.nix b/pkgs/by-name/di/digiham/package.nix
index 13fe0f3f9001..2e002cfbcd05 100644
--- a/pkgs/by-name/di/digiham/package.nix
+++ b/pkgs/by-name/di/digiham/package.nix
@@ -46,6 +46,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tools for decoding digital ham communication";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
-    teams = [ lib.teams.c3d2 ];
   };
 })
diff --git a/pkgs/by-name/dr/drone-runner-ssh/package.nix b/pkgs/by-name/dr/drone-runner-ssh/package.nix
index 214b1d4eabcd..14474709f69a 100644
--- a/pkgs/by-name/dr/drone-runner-ssh/package.nix
+++ b/pkgs/by-name/dr/drone-runner-ssh/package.nix
@@ -21,7 +21,6 @@ buildGoModule {
     description = "Experimental Drone runner that executes a pipeline on a remote machine";
     homepage = "https://github.com/drone-runners/drone-runner-ssh";
     license = licenses.unfreeRedistributable;
-    teams = [ teams.c3d2 ];
     mainProgram = "drone-runner-ssh";
   };
 }
diff --git a/pkgs/by-name/m1/m17-cxx-demod/package.nix b/pkgs/by-name/m1/m17-cxx-demod/package.nix
index 12d2536526e9..e57f43f375f7 100644
--- a/pkgs/by-name/m1/m17-cxx-demod/package.nix
+++ b/pkgs/by-name/m1/m17-cxx-demod/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/mobilinkd/m17-cxx-demod";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
-    teams = [ teams.c3d2 ];
     # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/op/openipmi/package.nix b/pkgs/by-name/op/openipmi/package.nix
index c8ace62f7daf..0aec715128c1 100644
--- a/pkgs/by-name/op/openipmi/package.nix
+++ b/pkgs/by-name/op/openipmi/package.nix
@@ -42,6 +42,5 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ arezvov ];
-    teams = [ teams.c3d2 ];
   };
 }
diff --git a/pkgs/by-name/wa/wander/package.nix b/pkgs/by-name/wa/wander/package.nix
index a921e5e5d308..2fe965315ce3 100644
--- a/pkgs/by-name/wa/wander/package.nix
+++ b/pkgs/by-name/wa/wander/package.nix
@@ -36,7 +36,6 @@ buildGoModule rec {
     description = "Terminal app/TUI for HashiCorp Nomad";
     license = licenses.mit;
     homepage = "https://github.com/robinovitch61/wander";
-    teams = [ teams.c3d2 ];
     mainProgram = "wander";
   };
 }
diff --git a/pkgs/development/python-modules/napalm/default.nix b/pkgs/development/python-modules/napalm/default.nix
index 07da3c408cf6..45976cf378d5 100644
--- a/pkgs/development/python-modules/napalm/default.nix
+++ b/pkgs/development/python-modules/napalm/default.nix
@@ -91,6 +91,5 @@ buildPythonPackage rec {
     description = "Network Automation and Programmability Abstraction Layer with Multivendor support";
     homepage = "https://github.com/napalm-automation/napalm";
     license = licenses.asl20;
-    teams = [ teams.c3d2 ];
   };
 }
diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
index cdac5ed055c1..22412de57ef2 100644
--- a/pkgs/development/python-modules/pycsdr/default.nix
+++ b/pkgs/development/python-modules/pycsdr/default.nix
@@ -27,6 +27,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/jketterl/pycsdr";
     description = "Bindings for the csdr library";
     license = lib.licenses.gpl3Only;
-    teams = [ lib.teams.c3d2 ];
   };
 }
diff --git a/pkgs/development/python-modules/pydigiham/default.nix b/pkgs/development/python-modules/pydigiham/default.nix
index 7145665b3701..779766c95636 100644
--- a/pkgs/development/python-modules/pydigiham/default.nix
+++ b/pkgs/development/python-modules/pydigiham/default.nix
@@ -38,6 +38,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/jketterl/pydigiham";
     description = "Bindings for the csdr library";
     license = lib.licenses.gpl3Only;
-    teams = [ lib.teams.c3d2 ];
   };
 }
