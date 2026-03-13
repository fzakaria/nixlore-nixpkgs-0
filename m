From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rpi-imager: refine darwin packaging
Date: Fri, 13 Mar 2026 22:54:18 +0000
Message-ID: <499700.patch.49ed40ab0ed6@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700/commits/49ed40ab0ed6f133909aebf238600d211fb5c88c
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 31358d3a9ae4..b34a43ff0f6c 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (
                        'COMMAND ''${CMAKE_COMMAND} -E echo "Skipping macdeployqt under Nix"'
 
       grep -Fq "name 'objects-*'" src/mac/PlatformPackaging.cmake
-      sed -i "/name 'objects-\\*'/c\\    COMMAND /bin/sh -c \":\"" src/mac/PlatformPackaging.cmake
+      sed -i "/name 'objects-\\*'/c\\    COMMAND ''${CMAKE_COMMAND} -E true" src/mac/PlatformPackaging.cmake
     '';
 
     preConfigure = ''
@@ -145,7 +145,7 @@ stdenv.mkDerivation (
       ''
       + lib.optionalString stdenv.hostPlatform.isDarwin ''
         wrapQtApp "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager"
-        makeQtWrapper "$out/Applications/rpi-imager.app/Contents/MacOS/rpi-imager" "$out/bin/rpi-imager"
+        ln -s ../Applications/rpi-imager.app/Contents/MacOS/rpi-imager "$out/bin/rpi-imager"
       '';
 
     env.LANG = "C.UTF-8";
