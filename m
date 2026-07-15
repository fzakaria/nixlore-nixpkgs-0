From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] stats: scope IOReport linkage
Date: Wed, 15 Jul 2026 21:24:06 +0000
Message-ID: <542371.patch.2b0756b5dd8b@nixpkgs.nixlore.dev>
In-Reply-To: <542371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371/commits/2b0756b5dd8b82052cc2ebef5b8b629e5f42dcfa
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index e66469b5ba07..7865dd6bfc79 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -67,9 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ leveldb ];
 
-  # Stats uses IOReport private API symbols declared in bridging headers
-  env.NIX_LDFLAGS = "-lIOReport";
-
   # Swift 5.10 doesn't support trailing commas in argument lists (Swift 6 feature)
   # Remove them from all Swift source files
   postPatch = ''
@@ -183,10 +180,10 @@ stdenv.mkDerivation (finalAttrs: {
       -o "$buildDir/libKit.dylib"
 
     buildFramework CPU "Modules/CPU/bridge.h" \
-      -lKit -framework IOKit
+      -lKit -lIOReport -framework IOKit
 
     buildFramework GPU "Modules/GPU/bridge.h" \
-      -lKit -framework IOKit -framework Metal
+      -lKit -lIOReport -framework IOKit -framework Metal
 
     buildFramework RAM "" \
       -lKit -framework IOKit
@@ -229,7 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
       -import-objc-header "Modules/Sensors/bridge.h" \
       -I "$buildDir" \
       -L "$buildDir" \
-      -lKit \
+      -lKit -lIOReport \
       -framework IOKit \
       -Xlinker -install_name -Xlinker "@rpath/Sensors.framework/Sensors" \
       "$buildDir/sensors_reader.o" \
