From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncps: install dbmate-wrapper for ncps as dbmate-ncps
Date: Thu, 08 Jan 2026 08:40:57 +0000
Message-ID: <478002.patch.45b9bf98e72d@nixpkgs.nixlore.dev>
In-Reply-To: <478002@nixpkgs.nixlore.dev>
References: <478002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478002/commits/45b9bf98e72def3334959d87c232605256b1a3fe
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncps/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index fa38bfc64e4c..c9d4d47349c3 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -5,15 +5,32 @@
   fetchFromGitHub,
   jq,
   lib,
+  makeWrapper,
   mariadb,
   minio,
   minio-client,
   postgresql,
   python3,
   redis,
+  writeShellScriptBin,
 }:
 
 let
+  dbmate-real = writeShellScriptBin "dbmate.real" ''
+    exec ${dbmate}/bin/dbmate "$@"
+  '';
+
+  dbmate-wrapper = buildGoModule {
+    pname = "ncps-dbmate-wrapper";
+    inherit (finalAttrs) version;
+
+    src = "${finalAttrs.src}/nix/dbmate-wrapper/src";
+
+    vendorHash = null;
+
+    subPackages = [ "." ];
+  };
+
   finalAttrs = {
     pname = "ncps";
     version = "0.6.0";
@@ -46,6 +63,7 @@ let
       postgresql # PostgreSQL for integration tests
       python3 # used for generating the ports
       redis # Redis for distributed locking integration tests
+      makeWrapper # For wrapping dbmate.
     ];
 
     # pre and post checks
@@ -68,6 +86,11 @@ let
     postInstall = ''
       mkdir -p $out/share/ncps
       cp -r db $out/share/ncps/db
+
+      makeWrapper ${dbmate-wrapper}/bin/dbmate-wrapper \
+        $out/bin/dbmate-ncps \
+        --prefix PATH : ${dbmate-real}/bin \
+        --set NCPS_DB_MIGRATIONS_DIR $out/share/ncps/db/migrations
     '';
 
     meta = {
