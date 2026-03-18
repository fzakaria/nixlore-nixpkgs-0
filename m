From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/shairport-sync: pass configuration as command line argument to ensure service reloads on configuration changes
Date: Wed, 18 Mar 2026 11:45:41 +0000
Message-ID: <500999.patch.5bc6cfa5d2e0@nixpkgs.nixlore.dev>
In-Reply-To: <500999@nixpkgs.nixlore.dev>
References: <500999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500999/commits/5bc6cfa5d2e027f0d37ec786b354ff82640ec4a1
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/shairport-sync.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index 3478e2ddc184..c1ea713fe5a7 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -157,16 +157,13 @@ in
       serviceConfig = {
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${lib.getExe cfg.package} ${cfg.arguments}";
+        ExecStart = "${lib.getExe cfg.package} --configfile=${configFile} ${cfg.arguments}";
         Restart = "on-failure";
         RuntimeDirectory = "shairport-sync";
       };
     };
 
-    environment = {
-      systemPackages = [ cfg.package ];
-      etc."shairport-sync.conf".source = configFile;
-    };
+    environment.systemPackages = [ cfg.package ];
   };
 
 }
