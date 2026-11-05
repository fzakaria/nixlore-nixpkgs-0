From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] faugus-launcher: provide gamemoderun and stop overriding LD_ variables
Date: Thu, 05 Nov 2026 00:35:44 +0000
Message-ID: <583394.patch.b556880479d1@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/b556880479d1e51e3cf2abed3678e74811b45a64
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 28 +++++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 474d29c93683..2c66cd443f6f 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -13,6 +13,7 @@
   libmanette,
   lsfg-vk,
   lsfgSupport ? false,
+  withGameMode ? true,
   meson,
   ninja,
   nix-update-script,
@@ -79,18 +80,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
-      --set LD_PRELOAD "libgamemode.so:$LD_PRELOAD"
-      --set LD_LIBRARY_PATH "${lib.getLib gamemode}/lib:$LD_LIBRARY_PATH"
+      ${lib.optionalString withGameMode ''
+        --prefix LD_PRELOAD : libgamemode.so
+        --prefix LD_LIBRARY_PATH : "${lib.getLib gamemode}/lib"
+      ''}
       --suffix PATH : "${
-        lib.makeBinPath [
-          coreutils
-          gawk
-          gnugrep
-          icoextract
-          pciutils
-          umu-launcher
-          xdg-utils
-        ]
+        lib.makeBinPath (
+          [
+            coreutils
+            gawk
+            gnugrep
+            icoextract
+            pciutils
+            umu-launcher
+            xdg-utils
+          ]
+          ++ lib.optional withGameMode gamemode
+        )
       }"
     )
   '';
