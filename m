From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tdarr: Add missing library directory option
Date: Fri, 03 Apr 2026 04:18:49 +0000
Message-ID: <506201.patch.c7c7e7d4a475@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201/commits/c7c7e7d4a4752360309aa1dccb5d21d38678452c
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tdarr/default.nix | 11 +++++++++++
 nixos/modules/services/misc/tdarr/server.nix  |  2 +-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tdarr/default.nix b/nixos/modules/services/misc/tdarr/default.nix
index 63bef40e7d94..df5791b0c0e1 100644
--- a/nixos/modules/services/misc/tdarr/default.nix
+++ b/nixos/modules/services/misc/tdarr/default.nix
@@ -31,6 +31,17 @@ in
       description = "Base directory for Tdarr data.";
     };
 
+    libraryDir = lib.mkOption {
+      type = lib.types.listOf (lib.types.path);
+      description = "Additional directories where your media library is stored";
+      example = lib.literalExpression ''
+        [
+          "/mnt/library1"
+          "/mnt/library2"
+        ]
+      '';
+    };
+
     user = lib.mkOption {
       type = lib.types.str;
       default = "tdarr";
diff --git a/nixos/modules/services/misc/tdarr/server.nix b/nixos/modules/services/misc/tdarr/server.nix
index 6d28fc5b9929..1449a9543bdb 100644
--- a/nixos/modules/services/misc/tdarr/server.nix
+++ b/nixos/modules/services/misc/tdarr/server.nix
@@ -136,7 +136,7 @@ in
         PrivateTmp = true;
         ProtectSystem = "strict";
         ProtectHome = true;
-        ReadWritePaths = [ cfg.dataDir ];
+        ReadWritePaths = [ cfg.dataDir ] ++ cfg.libraryDir;
       }
       // lib.optionalAttrs (cfg.server.environmentFile != null) {
         EnvironmentFile = cfg.server.environmentFile;
