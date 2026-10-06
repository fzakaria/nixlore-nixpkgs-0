From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archipelago: 0.6.7 -> 0.6.8
Date: Tue, 06 Oct 2026 17:57:29 +0000
Message-ID: <570958.patch.e20f91d2b8d3@nixpkgs.nixlore.dev>
In-Reply-To: <570958@nixpkgs.nixlore.dev>
References: <570958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570958/commits/e20f91d2b8d3cae140828ea144ca73c859211582
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archipelago/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
index b476f323a8c6..4f29d9dd23a2 100644
--- a/pkgs/by-name/ar/archipelago/package.nix
+++ b/pkgs/by-name/ar/archipelago/package.nix
@@ -17,10 +17,10 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "archipelago";
-  version = "0.6.7";
+  version = "0.6.8";
   src = fetchurl {
     url = "https://github.com/ArchipelagoMW/Archipelago/releases/download/${finalAttrs.version}/Archipelago_${finalAttrs.version}_linux-x86_64.AppImage";
-    hash = "sha256-a5UazzqGu7q4Zg1AYHnbQjCTQNdcNaL/gZUjYV3Rk5Q=";
+    hash = "sha256-EoH7e5gWvZGfkHMJPOr8s7GAQUP8IGv8NLcEFwB2JA4=";
   };
 
   dontUnpack = true;
@@ -74,16 +74,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  preFixup = ''
-    patchelf \
-      --replace-needed libcrypto.so.1.0.0 libcrypto.so \
-      --replace-needed libssl.so.1.0.0 libssl.so \
-      $out/lib/opt/Archipelago/EnemizerCLI/System.Security.Cryptography.Native.OpenSsl.so
-
-    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so \
-      $out/lib/opt/Archipelago/EnemizerCLI/libcoreclrtraceptprovider.so
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
