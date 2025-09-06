From: "Braian A. Diez" <bdiez19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiviewer-for-f1: 1.43.2 -> 2.1.0, fix build issues
Date: Sat, 06 Sep 2025 17:09:39 +0000
Message-ID: <440712.patch.8d2c544ef390@nixpkgs.nixlore.dev>
In-Reply-To: <440712@nixpkgs.nixlore.dev>
References: <440712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440712/commits/8d2c544ef390e9fdd8ac14f71b1e24b9dcc7dc6b
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index fbc83d2413ad..0160cb0bbdf7 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -25,15 +25,15 @@
   writeScript,
 }:
 let
-  id = "243289393";
+  id = "289869947";
 in
 stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
-  version = "1.43.2";
+  version = "2.1.0";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-wdA5f/80GkKP6LrrP2E6M9GY5bl6rg7Spz7NWB7cQjg=";
+    url = "https://releases.multiviewer.dev/download/${id}/multiviewer_${version}_amd64.deb";
+    sha256 = "sha256-H+tt2FiT1UxkWBxpuyOIUjRMOMl7kN/SFH/WqoRdVUU=";
   };
 
   nativeBuildInputs = [
@@ -83,13 +83,11 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin $out/share
-    mv -t $out/share usr/share/* usr/lib/multiviewer-for-f1
+    mv -t $out/share usr/share/* usr/lib/multiviewer
 
-    makeWrapper "$out/share/multiviewer-for-f1/MultiViewer for F1" $out/bin/multiviewer-for-f1 \
+    makeWrapper "$out/share/multiviewer/multiviewer" $out/bin/multiviewer \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [ libudev0-shim ]
-      }:\"$out/share/Multiviewer for F1\""
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libudev0-shim ]}:\"$out/share/multiviewer\""
 
     runHook postInstall
   '';
@@ -125,6 +123,6 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ babeuh ];
     platforms = [ "x86_64-linux" ];
-    mainProgram = "multiviewer-for-f1";
+    mainProgram = "multiviewer";
   };
 }
