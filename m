From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana: Remove js.map files by default
Date: Wed, 14 Oct 2026 08:29:29 +0000
Message-ID: <573934.patch.7c1da2411b7d@nixpkgs.nixlore.dev>
In-Reply-To: <573934@nixpkgs.nixlore.dev>
References: <573934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573934/commits/7c1da2411b7df2dc4e1185a7eb8532d8a6552a30
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 5ba1f85966d8..5c03ca311c89 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -17,6 +17,7 @@
   xcbuild,
   faketty,
   nodejs,
+  withSourceMaps ? false,
 }:
 
 buildGoModule (finalAttrs: {
@@ -140,6 +141,9 @@ buildGoModule (finalAttrs: {
     cp -r public conf $out/share/grafana/
     find "$out/share/grafana/public" -type d -name node_modules -prune -exec rm -rf {} +
     find "$out/share/grafana/public" -type f \( -name "*.ts" -o -name "*.tsx" -o -name "*.snap" \) -delete
+  ''
+  + lib.optionalString (!withSourceMaps) ''
+    find "$out/share/grafana/public" -type f -name "*.js.map" -delete
   '';
 
   postFixup = ''
