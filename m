From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] apache-orc: add nix-update-script
Date: Thu, 11 Sep 2025 17:25:00 +0000
Message-ID: <442105.patch.380f68525399@nixpkgs.nixlore.dev>
In-Reply-To: <442105@nixpkgs.nixlore.dev>
References: <442105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442105/commits/380f685253994d0cf367489927fd3aecb4e9b220
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-orc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
index 8966324b2161..2ae7f323cd4f 100644
--- a/pkgs/by-name/ap/apache-orc/package.nix
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -10,6 +10,7 @@
   snappy,
   zlib,
   zstd,
+  nix-update-script,
 }:
 
 let
@@ -72,6 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
     ZSTD_ROOT = zstd.dev;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/apache/orc/releases/tag/v${finalAttrs.version}";
     description = "Smallest, fastest columnar storage for Hadoop workloads";
