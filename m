From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] stats: derive framework names from module configuration
Date: Wed, 15 Jul 2026 21:24:08 +0000
Message-ID: <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
In-Reply-To: <542371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371/commits/32f776c9c5844ddf766d0a6ec9a8823ef2a17846
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stats/package.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 30051dcdec7c..f12b7c252b24 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -73,19 +73,7 @@ let
     { name = "Remote"; }
   ];
 
-  frameworks = [
-    "Kit"
-    "CPU"
-    "GPU"
-    "RAM"
-    "Disk"
-    "Net"
-    "Battery"
-    "Bluetooth"
-    "Sensors"
-    "Clock"
-    "Remote"
-  ];
+  frameworks = [ "Kit" ] ++ map (module: module.name) moduleConfigs;
   modules = lib.tail frameworks;
 
   toPlist = lib.generators.toPlist { escape = true; };
