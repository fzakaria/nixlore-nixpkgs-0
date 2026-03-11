From: "FazalAAli" <fazal.ali.contact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] surfshark: remove redundant autoPatchelfHook lines
Date: Wed, 11 Mar 2026 00:14:25 +0000
Message-ID: <498676.patch.a54244d311db@nixpkgs.nixlore.dev>
In-Reply-To: <498676@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676/commits/a54244d311db93e5c6efa5559724c9bbb23bebb0
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surfshark/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/su/surfshark/package.nix b/pkgs/by-name/su/surfshark/package.nix
index 2ae6ddae8cca..336a3d2037cb 100644
--- a/pkgs/by-name/su/surfshark/package.nix
+++ b/pkgs/by-name/su/surfshark/package.nix
@@ -65,7 +65,6 @@ let
     libxtst
   ];
 
-  libPath = lib.makeLibraryPath (deps ++ [ (lib.getLib systemd) ]);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "surfshark";
@@ -85,8 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = deps;
 
-  runtimeDependencies = [ (lib.getLib systemd) ];
-
   dontConfigure = true;
   dontBuild = true;
 
@@ -121,13 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace $out/share/applications/surfshark.desktop \
       --replace-fail "Exec=/opt/Surfshark/surfshark" "Exec=$out/bin/surfshark"
 
-    # Vulkan loader symlink (so bundled ANGLE finds libvulkan)
-    ln -sf ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 \
-      $out/share/surfshark/libvulkan.so.1
-
-    # Patch bundled GL libs rpath
-    patchelf $out/share/surfshark/lib*GL* --set-rpath ${libPath} || true
-
     makeBinaryWrapper $out/share/surfshark/surfshark $out/bin/surfshark \
       --add-flags "--no-sandbox" \
       --prefix PATH : ${
@@ -138,7 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
           iputils
         ]
       } \
-      --prefix LD_LIBRARY_PATH : ${libPath}
 
     runHook postInstall
   '';
