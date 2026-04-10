From: "Hunter Wilkins" <hunter.wilkins2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/metube: added cache directory to systemd service
Date: Fri, 10 Apr 2026 22:39:47 +0000
Message-ID: <508774.patch.5219d337a133@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774/commits/5219d337a133507c57ee6bb9c70e816f70e52b22
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/metube.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/metube.nix b/nixos/modules/services/web-apps/metube.nix
index efb0ae12f9d3..09dfb60fa81b 100644
--- a/nixos/modules/services/web-apps/metube.nix
+++ b/nixos/modules/services/web-apps/metube.nix
@@ -65,6 +65,7 @@ in
       PORT = lib.mkDefault "8081";
       STATE_DIR = "/var/lib/metube";
       TEMP_DIR = "/tmp";
+      XDG_CACHE_HOME = "/var/cache/metube";
     };
 
     systemd.tmpfiles.settings."10-metube".${cfg.settings.DOWNLOAD_DIR}.d = {
@@ -95,6 +96,8 @@ in
         Type = "simple";
         StateDirectory = "metube";
         StateDirectoryMode = "750";
+        CacheDirectory = "metube";
+        CacheDirectoryMode = "750";
         ReadWritePaths = [ cfg.settings.DOWNLOAD_DIR ];
         User = cfg.user;
         Group = cfg.group;
