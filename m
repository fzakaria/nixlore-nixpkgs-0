From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gerrit: Allow configuring a custom cache directory
Date: Sun, 05 Oct 2025 15:11:47 +0000
Message-ID: <448879.patch.977a032b7384@nixpkgs.nixlore.dev>
In-Reply-To: <448879@nixpkgs.nixlore.dev>
References: <448879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448879/commits/977a032b7384dd30121b8f4d9f35c8646112fc72
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index c1af294c7cd8..9c9dfe961af5 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -140,6 +140,12 @@ in
           `nix-shell -p util-linux --run uuidgen`.
         '';
       };
+
+      cacheDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/cache/gerrit";
+        description = "";
+      };
     };
   };
 
@@ -153,7 +159,7 @@ in
     ];
 
     services.gerrit.settings = {
-      cache.directory = "/var/cache/gerrit";
+      cache.directory = cfg.cacheDir;
       container.heapLimit = cfg.jvmHeapLimit;
       gerrit.basePath = lib.mkDefault "git";
       gerrit.serverId = cfg.serverId;
@@ -226,7 +232,7 @@ in
         StandardOutput = "journal";
         StateDirectory = "gerrit";
         StateDirectoryMode = "750";
-        CacheDirectory = "gerrit";
+        CacheDirectory = lib.mkIf (cfg.cacheDir == "/var/cache/gerrit") "gerrit";
         CacheDirectoryMode = "750";
         WorkingDirectory = "%S/gerrit";
         AmbientCapabilities = "";
