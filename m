From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gerrit: Allow configuring a custom state directory
Date: Sun, 05 Oct 2025 15:11:48 +0000
Message-ID: <448879.patch.3f13c7f56416@nixpkgs.nixlore.dev>
In-Reply-To: <448879@nixpkgs.nixlore.dev>
References: <448879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448879/commits/3f13c7f56416091ab31af858b4f09b4e54c6f94c
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 9c9dfe961af5..4c35cb66a8cd 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -146,6 +146,12 @@ in
         default = "/var/cache/gerrit";
         description = "";
       };
+
+      stateDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/gerrit";
+        description = "";
+      };
     };
   };
 
@@ -196,10 +202,10 @@ in
       ];
 
       environment = {
-        GERRIT_HOME = "%S/gerrit";
+        GERRIT_HOME = "${cfg.stateDir}/gerrit";
         GERRIT_TMP = "%T";
-        HOME = "%S/gerrit";
-        XDG_CONFIG_HOME = "%S/gerrit/.config";
+        HOME = "${cfg.stateDir}/gerrit";
+        XDG_CONFIG_HOME = "${cfg.stateDir}/gerrit/.config";
       };
 
       preStart = ''
@@ -230,11 +236,11 @@ in
         LimitNOFILE = 4096;
         StandardInput = "socket";
         StandardOutput = "journal";
-        StateDirectory = "gerrit";
+        StateDirectory = lib.mkIf (cfg.stateDir == "/var/lib/gerrit") "gerrit";
         StateDirectoryMode = "750";
         CacheDirectory = lib.mkIf (cfg.cacheDir == "/var/cache/gerrit") "gerrit";
         CacheDirectoryMode = "750";
-        WorkingDirectory = "%S/gerrit";
+        WorkingDirectory = "${cfg.stateDir}/gerrit";
         AmbientCapabilities = "";
         CapabilityBoundingSet = "";
         LockPersonality = true;
