From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adalanche: 2024.1.11 -> 1014
Date: Sun, 25 Oct 2026 17:55:20 +0000
Message-ID: <578919.patch.b895e54a0aa2@nixpkgs.nixlore.dev>
In-Reply-To: <578919@nixpkgs.nixlore.dev>
References: <578919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578919/commits/b895e54a0aa2153322fbb38e7911d95aca4c1b18
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lkarlslund/Adalanche/releases/tag/v1014
---
 pkgs/by-name/ad/adalanche/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ad/adalanche/package.nix b/pkgs/by-name/ad/adalanche/package.nix
index 9668bf657fae..1d1647a4b728 100644
--- a/pkgs/by-name/ad/adalanche/package.nix
+++ b/pkgs/by-name/ad/adalanche/package.nix
@@ -1,22 +1,23 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
+  gitUpdater,
   libpcap,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "adalanche";
-  version = "2024.1.11";
+  version = "1014";
 
   src = fetchFromGitHub {
     owner = "lkarlslund";
     repo = "adalanche";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-SJa2PQCXTYdv5jMucpJOD2gC7Qk2dNdINHW4ZvLXSLw=";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-y3+YEDZtTPl65vNjEKG69LacBxV3SFqr4xOko8doulk=";
   };
 
-  vendorHash = "sha256-3HulDSR6rWyxvImWBH1m5nfUwnUDQO9ALfyT2D8xmJc=";
+  vendorHash = "sha256-J9aZKGeiLeiNiYyWlzIZLmC3CjaeAXqSa4q+7PDJ7c4=";
 
   # The collectors are for Windows only.
   excludedPackages = [
@@ -24,16 +25,15 @@ buildGoModule (finalAttrs: {
     "localmachine/collect"
   ];
 
-  buildInputs = [
-    libpcap
-  ];
+  buildInputs = [ libpcap ];
 
   ldflags = [
     "-s"
-    "-w"
     "-X=github.com/lkarlslund/adalanche/modules/version.Version=${finalAttrs.version}"
   ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Active Directory ACL Visualizer and Explorer";
     homepage = "https://github.com/lkarlslund/adalanche";
