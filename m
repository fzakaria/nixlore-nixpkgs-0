From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat-web: fix build
Date: Fri, 27 Mar 2026 06:11:14 +0000
Message-ID: <503960.patch.99ede64fb140@nixpkgs.nixlore.dev>
In-Reply-To: <503960@nixpkgs.nixlore.dev>
References: <503960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503960/commits/99ede64fb140dbef5c6fba91360243e3838cd7b0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix b/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
index 3d9e1cd00118..ef8a0888a144 100644
--- a/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
+++ b/pkgs/by-name/fl/fluffychat/vodozemac-wasm.nix
@@ -69,12 +69,12 @@ stdenv.mkDerivation {
 
   cargoDeps = symlinkJoin {
     name = "vodozemac-wasm-cargodeps";
-    paths = [
-      pubSources.flutter_vodozemac.passthru.cargoDeps
-      # Pull in rust vendor so we don't have to vendor rustLibSrc again
-      # This is required because `-Z build-std=std,panic_abort` rebuilds std
-      rustPlatform.rustVendorSrc
-    ];
+    paths = [ pubSources.flutter_vodozemac.passthru.cargoDeps ];
+    # Pull in rust vendor so we don't have to vendor rustLibSrc again
+    # This is required because `-Z build-std=std,panic_abort` rebuilds std
+    postBuild = ''
+      cp -rsn ${rustPlatform.rustVendorSrc}/* $out/*/
+    '';
   };
 
   nativeBuildInputs = [
