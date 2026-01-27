From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/38] disko: also build on macOS
Date: Tue, 27 Jan 2026 15:20:23 +0000
Message-ID: <484408.patch.3d7994627bc2@nixpkgs.nixlore.dev>
In-Reply-To: <484408@nixpkgs.nixlore.dev>
References: <484408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484408/commits/3d7994627bc2a161bd8136952d6a34f77d3497e6
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nix-community/disko/blob/00395d188e3594a1507f214a2f15d4ce5c07cb28/package.nix
---
 pkgs/by-name/di/disko/package.nix | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/di/disko/package.nix b/pkgs/by-name/di/disko/package.nix
index 01fd4141fe1a..8e76815b5976 100644
--- a/pkgs/by-name/di/disko/package.nix
+++ b/pkgs/by-name/di/disko/package.nix
@@ -7,6 +7,7 @@
   nix,
   nixos-install,
   coreutils,
+  xcp,
   testers,
 }:
 
@@ -26,17 +27,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/bin $out/share/disko
     cp -r install-cli.nix cli.nix default.nix disk-deactivate lib $out/share/disko
 
-    for i in disko disko-install; do
+    scripts=(disko)
+    ${lib.optionalString (!stdenvNoCC.isDarwin) ''
+      scripts+=(disko-install)
+    ''}
+
+    for i in "''${scripts[@]}"; do
       sed -e "s|libexec_dir=\".*\"|libexec_dir=\"$out/share/disko\"|" "$i" > "$out/bin/$i"
       chmod 755 "$out/bin/$i"
       wrapProgram "$out/bin/$i" \
         --set DISKO_VERSION "${finalAttrs.version}" \
         --prefix PATH : ${
-          lib.makeBinPath [
-            nix
-            coreutils
-            nixos-install
-          ]
+          lib.makeBinPath (
+            [
+              nix
+              coreutils
+              xcp
+            ]
+            ++ lib.optional (!stdenvNoCC.isDarwin) nixos-install
+          )
         }
     done
     runHook postInstall
@@ -45,7 +54,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/disko --help
-    $out/bin/disko-install --help
+    ${lib.optionalString (!stdenvNoCC.isDarwin) ''
+      $out/bin/disko-install --help
+    ''}
     runHook postInstallCheck
   '';
 
@@ -60,7 +71,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       mic92
       lassulus
       iFreilicht
+      Enzime
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
