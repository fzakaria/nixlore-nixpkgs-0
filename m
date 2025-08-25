From: "Nico Bellack" <nico@bellack.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roomarranger: 10.0.1 -> 10.2
Date: Mon, 25 Aug 2025 15:27:21 +0000
Message-ID: <436800.patch.da0473abf135@nixpkgs.nixlore.dev>
In-Reply-To: <436800@nixpkgs.nixlore.dev>
References: <436800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436800/commits/da0473abf1358f25ca28fe6f9f1bd69b0a606984
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roomarranger/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
index 4b0e2630dadd..6ed69b6d8cda 100644
--- a/pkgs/by-name/ro/roomarranger/package.nix
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -15,7 +15,7 @@ let
     exec = "roomarranger";
     name = "roomarranger";
     desktopName = "Room Arranger";
-    genericName = "Design your room, office, apartment, house.";
+    genericName = "Design your room, office, apartment or house, plan gardens and more...";
     icon = "roomarranger-icon";
     terminal = false;
     categories = [ "Graphics" ];
@@ -28,11 +28,11 @@ in
 
 stdenv.mkDerivation {
   pname = "roomarranger";
-  version = "10.0.1";
+  version = "10.2";
 
   src = fetchurl {
-    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1001-linux64.tar.gz";
-    hash = "sha256-OwJSOfyTQinVKzrJftpFa5NN1kGweBezedpL2aE4LbE=";
+    url = "https://f000.backblazeb2.com/file/rooarr/rooarr1020-linux64.tar.gz";
+    hash = "sha256-24AGP2le5HfcVMlqDjiMRcRWKU/zjACV7KzJlVWMpkw=";
   };
 
   nativeBuildInputs = [
@@ -53,9 +53,6 @@ stdenv.mkDerivation {
     mkdir -p $out/lib $out/bin
     cp -r rooarr-bin/* $out/lib/
 
-    # Delete bundled dynamic libraries that reference major Qt version 6
-    rm -f $out/lib/*.6
-
     ln -s $out/lib/RoomArranger $out/bin/roomarranger
 
     # Install application icons
