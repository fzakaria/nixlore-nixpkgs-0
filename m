From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir: 2.17.2 -> 3.0.0
Date: Fri, 31 Oct 2025 15:35:20 +0000
Message-ID: <457277.patch.a61020a1560d@nixpkgs.nixlore.dev>
In-Reply-To: <457277@nixpkgs.nixlore.dev>
References: <457277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457277/commits/a61020a1560db59f4f9d4ee8581bc9ceb0b83756
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/grafana/mimir/releases/tag/mimir-3.0.0
---
 pkgs/by-name/mi/mimir/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index 6dae638cf3d0..abc11fd89570 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -5,15 +5,15 @@
   nixosTests,
   nix-update-script,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mimir";
-  version = "2.17.2";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
-    rev = "mimir-${version}";
+    rev = "mimir-${finalAttrs.version}";
     owner = "grafana";
     repo = "mimir";
-    hash = "sha256-aESZvcKZQwT563cGQQcrMTXEPo55niS8cQrGFFrLfoU=";
+    hash = "sha256-eLdlfGz5OQ3bPWhO2niBynaIPtxXg3x2qD89VK7uuA0=";
   };
 
   vendorHash = null;
@@ -54,7 +54,7 @@ buildGoModule rec {
     [
       "-s"
       "-w"
-      "-X ${t}.Version=${version}"
+      "-X ${t}.Version=${finalAttrs.version}"
       "-X ${t}.Revision=unknown"
       "-X ${t}.Branch=unknown"
     ];
@@ -62,6 +62,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Grafana Mimir provides horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. ";
     homepage = "https://github.com/grafana/mimir";
+    changelog = "https://github.com/grafana/mimir/releases/tag/mimir-${finalAttrs.version}";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [
       happysalada
@@ -69,4 +70,4 @@ buildGoModule rec {
       adamcstephens
     ];
   };
-}
+})
