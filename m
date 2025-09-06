From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] vapor: address review feedback
Date: Sat, 06 Sep 2025 00:33:57 +0000
Message-ID: <440549.patch.83a3826843e6@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/83a3826843e68cbb4726bc1111cebafb4c3387f8
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Convert to finalAttrs pattern as requested by @JohnRTitor
- Replace 'with lib' with explicit lib. prefixes
- Use finalAttrs.version and finalAttrs.pname for proper overriding support
- Maintain all existing functionality and formatting compliance

Addresses: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2328363645
Addresses: https://github.com/NixOS/nixpkgs/pull/440549#discussion_r2328363810
---
 pkgs/by-name/va/vapor/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
index 1627dbf3a6c6..300fa43a3b8b 100644
--- a/pkgs/by-name/va/vapor/package.nix
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vapor";
   version = "4.105.0";
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
         mkdir -p $out/bin
         cat > $out/bin/vapor-version << 'EOF'
     #!/bin/sh
-    echo "Vapor ${version}"
+    echo "Vapor ${finalAttrs.version}"
     echo "Sources available at: $out/share/vapor"
     echo "To use in your Swift project, add the following to your Package.swift:"
     echo '.package(path: "'$out'/share/vapor")'
@@ -39,9 +39,9 @@ stdenv.mkDerivation rec {
         runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { attrPath = pname; };
+  passthru.updateScript = nix-update-script { attrPath = finalAttrs.pname; };
 
-  meta = with lib; {
+  meta = {
     description = "Server-side Swift HTTP web framework";
     longDescription = ''
       Vapor is an HTTP web framework for Swift. It provides a beautifully
@@ -50,9 +50,9 @@ stdenv.mkDerivation rec {
       Vapor allows you to build high-performant, scalable APIs and HTTP servers.
     '';
     homepage = "https://vapor.codes";
-    changelog = "https://github.com/vapor/vapor/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-    platforms = with platforms; darwin ++ linux;
+    changelog = "https://github.com/vapor/vapor/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
-}
+})
