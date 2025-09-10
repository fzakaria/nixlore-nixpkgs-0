From: "Tim Loyer" <tim.loyer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move environment attribute up to correct object
Date: Wed, 10 Sep 2025 21:53:57 +0000
Message-ID: <441902.patch.1d15a4d66363@nixpkgs.nixlore.dev>
In-Reply-To: <441902@nixpkgs.nixlore.dev>
References: <441902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441902/commits/1d15a4d66363b24dadbe6fb22bd97c4124d51eb7
X-GitHub-Login: TimothyLoyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment attribut was set as a subset of serviceConfig when it should be a direct child of the calibre-web service.
---
 nixos/modules/services/web-apps/calibre-web.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 82e58873f733..96f7ce4ac58e 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -159,6 +159,7 @@ in
         description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
+        environment.CACHE_DIR = "/var/cache/calibre-web";
 
         serviceConfig = {
           Type = "simple";
@@ -181,7 +182,6 @@ in
 
           CacheDirectory = "calibre-web";
           CacheDirectoryMode = "0750";
-          environment.CACHE_DIR = "/var/cache/calibre-web";
         }
         // lib.optionalAttrs (!(lib.hasPrefix "/" cfg.dataDir)) {
           StateDirectory = cfg.dataDir;
