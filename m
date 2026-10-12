From: "Dan Callaghan" <dan.callaghan@morsemicro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomachine-client: 9.5.7 -> 10.2.3
Date: Mon, 12 Oct 2026 21:57:57 +0000
Message-ID: <573400.patch.082c21a85b0d@nixpkgs.nixlore.dev>
In-Reply-To: <573400@nixpkgs.nixlore.dev>
References: <573400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573400/commits/082c21a85b0d5020170bad46674dd1da49c00dec
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 9.x downloads are no longer available.

Fixes #513209, #550535.
---
 pkgs/by-name/no/nomachine-client/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/no/nomachine-client/package.nix b/pkgs/by-name/no/nomachine-client/package.nix
index bf093a2414b0..e7a5a9be3510 100644
--- a/pkgs/by-name/no/nomachine-client/package.nix
+++ b/pkgs/by-name/no/nomachine-client/package.nix
@@ -9,10 +9,10 @@
   libpulseaudio,
 }:
 let
-  versionMajor = "9.5";
-  versionMinor = "7";
-  versionBuild_x86_64 = "2";
-  versionBuild_i686 = "2";
+  versionMajor = "10.2";
+  versionMinor = "3";
+  versionBuild_x86_64 = "1";
+  versionBuild_i686 = "1";
 in
 stdenv.mkDerivation rec {
   pname = "nomachine-client";
@@ -21,13 +21,13 @@ stdenv.mkDerivation rec {
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
-        url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
-        sha256 = "sha256-8f4ZL3Ko5VunojXLvTS9P3oB+ZVCSYIA0GIjM8VpUO4=";
+        url = "https://web9001.nomachine.com/download/${versionMajor}/Linux/nomachine-player_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
+        hash = "sha256-JOg97ElcbLM6uc6DCAwfGnoytsEgY/BSFmmdIE4oC1o=";
       }
     else if stdenv.hostPlatform.system == "i686-linux" then
       fetchurl {
-        url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_i686}_i686.tar.gz";
-        sha256 = "sha256-Yr0bw7PW34Nga8vj3TxdFFyDiVVnHJ6lBdNskOyQ8m8=";
+        url = "https://web9001.nomachine.com/download/${versionMajor}/Linux/nomachine-player_${version}_${versionBuild_i686}_i686.tar.gz";
+        hash = "sha256-Shq1vkmOIUwANRLizoUMQPz0ul6MOm+LQJTr+pOTJfU=";
       }
     else
       throw "NoMachine client is not supported on ${stdenv.hostPlatform.system}";
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.mkLicense {
       shortName = "noMachine";
-      fullName = "NoMachine End User License Agreement, version 9";
+      fullName = "NoMachine End User License Agreement, version 10";
       url = "https://www.nomachine.com/licensing/nomachine-end-user-license-agreement";
       free = false;
     };
