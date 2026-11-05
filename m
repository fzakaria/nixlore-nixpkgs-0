From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] faugus-launcher: keep build tools out of PYTHONPATH
Date: Thu, 05 Nov 2026 00:35:46 +0000
Message-ID: <583394.patch.b51d83894e06@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/b51d83894e06c82d4a6ed45856c497555909aad4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expanding $PYTHONPATH in preFixup baked in meson and added it to the runtime closure.
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index b5bf23412b40..4c72094298fc 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -76,9 +76,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "/usr/lib/liblsfg-vk-layer.so" "${lib.getLib lsfg-vk}/lib/liblsfg-vk-layer.so"
   '';
 
-  preFixup = ''
+  dontWrapGApps = true;
+
+  postFixup = ''
     gappsWrapperArgs+=(
-      --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
       ${lib.optionalString withGameMode ''
         --prefix LD_PRELOAD : libgamemode.so
         --prefix LD_LIBRARY_PATH : "${lib.getLib gamemode}/lib"
@@ -98,6 +100,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         )
       }"
     )
+    wrapGApp $out/bin/faugus-launcher
   '';
 
   # has no tests
