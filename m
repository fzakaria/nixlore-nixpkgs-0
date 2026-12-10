From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/image/repart: add extraArgs option
Date: Thu, 10 Dec 2026 02:27:02 +0000
Message-ID: <600128.patch.64bc5a94ac86@nixpkgs.nixlore.dev>
In-Reply-To: <600128@nixpkgs.nixlore.dev>
References: <600128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600128/commits/64bc5a94ac865b60ef0f191ee7f9d165c0fa9d6b
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/repart-image.nix |  6 ++++--
 nixos/modules/image/repart.nix       | 11 +++++++++++
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index b3458a414ba9..c82519c4658f 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -41,6 +41,7 @@
   sectorSize,
   mkfsEnv ? { },
   createEmpty ? true,
+  extraArgs ? [ ],
 }:
 
 let
@@ -184,7 +185,8 @@ stdenvNoCC.mkDerivation (
     ]
     ++ lib.optionals (sectorSize != null) [
       "--sector-size=${toString sectorSize}"
-    ];
+    ]
+    ++ extraArgs;
 
     dontUnpack = true;
     dontConfigure = true;
@@ -205,7 +207,7 @@ stdenvNoCC.mkDerivation (
 
       echo "Building image with systemd-repart..."
       unshare --map-root-user fakeroot systemd-repart \
-        ''${systemdRepartFlags[@]} \
+        "''${systemdRepartFlags[@]}" \
         ${baseName}.raw \
         | tee repart-output.json
 
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 98a79b384fbd..52914f594951 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -274,6 +274,16 @@ in
       '';
     };
 
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = ''
+        Extra command-line arguments to pass to systemd-repart.
+
+        See {manpage}`systemd-repart(8)` for all available options.
+      '';
+    };
+
     finalPartitions = lib.mkOption {
       type = lib.types.attrs;
       internal = true;
@@ -401,6 +411,7 @@ in
                 imageSize
                 sectorSize
                 finalPartitions
+                extraArgs
                 ;
               inherit fileSystems definitionsDirectory mkfsEnv;
             };
