From: "Andreas" <asamonik@student.tugraz.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expresslrs-configurator: add Python to runtime PATH
Date: Sun, 29 Nov 2026 21:38:42 +0000
Message-ID: <595239.patch.1d480e41a529@nixpkgs.nixlore.dev>
In-Reply-To: <595239@nixpkgs.nixlore.dev>
References: <595239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595239/commits/1d480e41a529667943c63e74c17f234fcc11b6dc
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expresslrs-configurator/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/expresslrs-configurator/package.nix b/pkgs/by-name/ex/expresslrs-configurator/package.nix
index 2074b1c224fd..d07956088e66 100644
--- a/pkgs/by-name/ex/expresslrs-configurator/package.nix
+++ b/pkgs/by-name/ex/expresslrs-configurator/package.nix
@@ -8,6 +8,7 @@
   electron,
   asar,
   git,
+  python3,
 }:
 
 let
@@ -65,7 +66,12 @@ stdenv.mkDerivation {
 
     makeWrapper '${lib.getExe electron}' "$out/bin/${pname}" \
       --add-flags "$out/${resourcesPath}/app.asar" \
-      --prefix PATH : ${lib.makeBinPath [ git ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          python3
+        ]
+      } \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]} \
       --set ELECTRON_OVERRIDE_DIST_PATH "${electron}/lib/electron" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
