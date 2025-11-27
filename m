From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spacetimedb: add nix-update-script
Date: Thu, 27 Nov 2025 23:04:01 +0000
Message-ID: <465769.patch.995c7a01a3fb@nixpkgs.nixlore.dev>
In-Reply-To: <465769@nixpkgs.nixlore.dev>
References: <465769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465769/commits/995c7a01a3fbfb7018cc688e9e364a613bc76605
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacetimedb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 6a7c9205c947..0e3f3afca43d 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -10,6 +10,7 @@
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
@@ -64,6 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mv $out/bin/spacetimedb-cli $out/bin/spacetime
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Full-featured relational database system that lets you run your application logic inside the database";
     homepage = "https://github.com/clockworklabs/SpacetimeDB";
