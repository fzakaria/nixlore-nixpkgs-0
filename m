From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ncps: move dbmate-wrapped into passthru
Date: Sun, 15 Feb 2026 13:45:30 +0000
Message-ID: <490669.patch.2951072c8c57@nixpkgs.nixlore.dev>
In-Reply-To: <490669@nixpkgs.nixlore.dev>
References: <490669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490669/commits/2951072c8c57190d11447084d6792a1fe88e66a0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 2df3f7148bb8..c364f89ddd84 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -21,17 +21,6 @@ let
     exec ${dbmate}/bin/dbmate "$@"
   '';
 
-  dbmate-wrapper = buildGoModule {
-    pname = "ncps-dbmate-wrapper";
-    inherit (finalAttrs) version;
-
-    src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
-
-    vendorHash = null;
-
-    subPackages = [ "." ];
-  };
-
   finalAttrs = {
     pname = "ncps";
     version = "0.8.5";
@@ -68,7 +57,7 @@ let
       mkdir -p $out/share/ncps
       cp -r db $out/share/ncps/db
 
-      makeWrapper ${dbmate-wrapper}/bin/dbmate-wrapper \
+      makeWrapper ${finalAttrs.passthru.dbmate-wrapper}/bin/dbmate-wrapper \
         $out/bin/dbmate-ncps \
         --prefix PATH : ${dbmate-real}/bin \
         --set NCPS_DB_MIGRATIONS_DIR $out/share/ncps/db/migrations
@@ -96,6 +85,17 @@ let
     '';
 
     passthru = {
+      dbmate-wrapper = buildGoModule {
+        pname = "ncps-dbmate-wrapper";
+        inherit (finalAttrs) version;
+
+        src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
+
+        vendorHash = null;
+
+        subPackages = [ "." ];
+      };
+
       updateScript = nix-update-script { };
     };
 
