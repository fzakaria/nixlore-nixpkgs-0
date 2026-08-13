From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purpur: 1.21.10r2535 -> 26.2r2622
Date: Thu, 13 Aug 2026 22:22:07 +0000
Message-ID: <552455.patch.f470984ece61@nixpkgs.nixlore.dev>
In-Reply-To: <552455@nixpkgs.nixlore.dev>
References: <552455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552455/commits/f470984ece61938a2a695f4ce3802e76fa1a6dbc
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purpur/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pu/purpur/package.nix b/pkgs/by-name/pu/purpur/package.nix
index 51fdcf6a53a2..518e4c4199f9 100644
--- a/pkgs/by-name/pu/purpur/package.nix
+++ b/pkgs/by-name/pu/purpur/package.nix
@@ -5,17 +5,19 @@
   nixosTests,
   jre_headless,
   makeWrapper,
+  udev,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "purpur";
-  version = "1.21.10r2535";
+  version = "26.2r2622";
 
   src = fetchurl {
     url = "https://api.purpurmc.org/v2/purpur/${
       builtins.replaceStrings [ "r" ] [ "/" ] finalAttrs.version
     }/download";
-    sha256 = "sha256-QVl4Nnewi2OVeC5hUMsoZGxw7ZiLeUjAngGqWl6Q9Ug=";
+
+    sha256 = "sha256-p9DZDTf64SrxbMXSMGTqh91LTje9pdEIHhzvOGAbC6M=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -26,8 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin $out/lib/minecraft
     cp -v $src $out/lib/minecraft/server.jar
 
-    makeWrapper ${jre_headless}/bin/java $out/bin/minecraft-server \
-      --add-flags "-jar $out/lib/minecraft/server.jar nogui"
+    makeWrapper ${lib.getExe jre_headless} $out/bin/minecraft-server \
+      --append-flags "-jar $out/lib/minecraft/server.jar nogui" \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}"}
   '';
 
   dontUnpack = true;
@@ -46,7 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      yuannan
+    ];
     mainProgram = "minecraft-server";
   };
 })
