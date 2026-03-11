From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pixinsight: inherit meta correctly
Date: Wed, 11 Mar 2026 11:13:28 +0000
Message-ID: <498806.patch.a9d937331d3b@nixpkgs.nixlore.dev>
In-Reply-To: <498806@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806/commits/a9d937331d3b2ea5aa35a2c1d2e6dc9ff9f12d2e
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 0cbed4a99ba5..1b589aaf1188 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -163,13 +163,15 @@ buildFHSEnv {
     unwrapped = pixinsight;
   };
 
-  inherit (pixinsight.meta)
-    description
-    homepage
-    license
-    maintainers
-    platforms
-    sourceProvenance
-    hydraPlatforms
-    ;
+  meta = {
+    inherit (pixinsight.meta)
+      description
+      homepage
+      license
+      maintainers
+      platforms
+      sourceProvenance
+      hydraPlatforms
+      ;
+  };
 }
