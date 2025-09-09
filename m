From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: fix malformed environment variable
Date: Tue, 09 Sep 2025 15:16:20 +0000
Message-ID: <441487.patch.6483a3e01223@nixpkgs.nixlore.dev>
In-Reply-To: <441487@nixpkgs.nixlore.dev>
References: <441487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441487/commits/6483a3e01223c98cd30cfe0fed4fde910d3ed4c6
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/calibre-web.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 82e58873f733..508a1ece72c0 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -160,6 +160,9 @@ in
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
 
+        # fix book cover cache directory defaults to a path under /nix/store/
+        environment.CACHE_DIR = "/var/cache/calibre-web";
+
         serviceConfig = {
           Type = "simple";
           User = cfg.user;
@@ -181,7 +184,6 @@ in
 
           CacheDirectory = "calibre-web";
           CacheDirectoryMode = "0750";
-          environment.CACHE_DIR = "/var/cache/calibre-web";
         }
         // lib.optionalAttrs (!(lib.hasPrefix "/" cfg.dataDir)) {
           StateDirectory = cfg.dataDir;
