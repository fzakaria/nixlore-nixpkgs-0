From: "unazikx" <xfalwa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood: add dataDir
Date: Sun, 22 Feb 2026 09:17:07 +0000
Message-ID: <492979.patch.8f5c20f22df5@nixpkgs.nixlore.dev>
In-Reply-To: <492979@nixpkgs.nixlore.dev>
References: <492979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492979/commits/8f5c20f22df5d3eb2d9e724990db727c7863ce7b
X-GitHub-Login: unazikx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++++++
 nixos/modules/services/torrent/flood.nix | 18 ++++++++++++++----
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e059fbe561b..49426b59770e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27696,6 +27696,12 @@
     githubId = 20206121;
     name = "umlx5h";
   };
+  unazikx = {
+    name = "Aziz Kurbonov";
+    github = "unazikx";
+    githubId = 189107707;
+    email = "xfalwa@gmail.com";
+  };
   uncenter = {
     name = "uncenter";
     email = "uncenter@uncenter.dev";
diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
index 658ce55939f6..1a019abaf2b7 100644
--- a/nixos/modules/services/torrent/flood.nix
+++ b/nixos/modules/services/torrent/flood.nix
@@ -10,8 +10,6 @@ let
   cfg = config.services.flood;
 in
 {
-  meta.maintainers = with lib.maintainers; [ thiagokokada ];
-
   options.services.flood = {
     enable = lib.mkEnableOption "flood";
     package = lib.mkPackageOption pkgs "flood" { };
@@ -30,6 +28,11 @@ in
       default = "localhost";
       example = "::";
     };
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      description = "Directory for `flood` config and db.";
+      default = "/var/lib/flood";
+    };
     extraArgs = lib.mkOption {
       type = with lib.types; listOf str;
       description = "Extra arguments passed to `flood`.";
@@ -56,7 +59,8 @@ in
             cfg.host
             "--port"
             (toString cfg.port)
-            "--rundir=/var/lib/flood"
+            "--rundir"
+            cfg.dataDir
           ]
           ++ cfg.extraArgs
         );
@@ -84,7 +88,8 @@ in
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
-        StateDirectory = "flood";
+        StateDirectory = baseNameOf cfg.dataDir;
+        StateDirectoryMode = lib.mkDefault 775;
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
@@ -98,4 +103,9 @@ in
       cfg.port
     ];
   };
+
+  meta.maintainers = with lib.maintainers; [
+    thiagokokada
+    unazikx
+  ];
 }
