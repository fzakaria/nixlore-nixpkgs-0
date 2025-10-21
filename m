From: "eli n chokeir" <ltpie12345+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] formatting
Date: Tue, 21 Oct 2025 05:50:13 +0000
Message-ID: <454096.patch.598c087e9f9e@nixpkgs.nixlore.dev>
In-Reply-To: <454096@nixpkgs.nixlore.dev>
References: <454096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454096/commits/598c087e9f9e290bda5104be8508a0480b114ef4
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/ipfs-desktop/default.nix       | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/ipfs-desktop/default.nix b/pkgs/applications/networking/ipfs-desktop/default.nix
index 0aa4f1ea1d5f..324ac1b01fa8 100644
--- a/pkgs/applications/networking/ipfs-desktop/default.nix
+++ b/pkgs/applications/networking/ipfs-desktop/default.nix
@@ -99,38 +99,48 @@ stdenv.mkDerivation rec {
     comment = "An unobtrusive and user-friendly desktop application for IPFS";
     desktopName = "IPFS Desktop";
     genericName = "IPFS Desktop";
-    categories = [ "Network" "P2P" "FileTransfer" ];
-    keywords = [ "ipfs" "p2p" "distributed" "web" "dweb" ];
+    categories = [
+      "Network"
+      "P2P"
+      "FileTransfer"
+    ];
+    keywords = [
+      "ipfs"
+      "p2p"
+      "distributed"
+      "web"
+      "dweb"
+    ];
     startupWMClass = "IPFS Desktop";
     mimeTypes = [ "application/x-ipfs" ];
   };
 
   installPhase = ''
     runHook preInstall
-    
+
     # Create directories
     mkdir -p $out/{bin,lib/ipfs-desktop,share/pixmaps}
-    
+
     # Copy the pre-built application
     cp -r * $out/lib/ipfs-desktop/
-    
+
     # Create wrapper script
     makeWrapper $out/lib/ipfs-desktop/ipfs-desktop $out/bin/ipfs-desktop \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
       --set ELECTRON_IS_DEV 0 \
       --set ELECTRON_FORCE_IS_PACKAGED 1
-    
+
     # Install desktop file
     mkdir -p $out/share/applications
     cp ${desktopItem}/share/applications/* $out/share/applications/
-    
+
     # Copy icon if available
     if [ -f "resources/app.asar.unpacked/assets/icon.png" ]; then
       cp resources/app.asar.unpacked/assets/icon.png $out/share/pixmaps/ipfs-desktop.png
     elif [ -f "assets/icon.png" ]; then
       cp assets/icon.png $out/share/pixmaps/ipfs-desktop.png
     fi
-    
+
     runHook postInstall
   '';
 
@@ -142,7 +152,7 @@ stdenv.mkDerivation rec {
     description = "Desktop application for IPFS";
     homepage = "https://github.com/ipfs/ipfs-desktop";
     license = licenses.mit;
-    maintainers = with maintainers; [ hi ];
+    maintainers = with maintainers; [ ltpie123 ];
     platforms = platforms.linux;
     mainProgram = "ipfs-desktop";
   };
