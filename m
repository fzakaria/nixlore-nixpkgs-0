From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xurls: fix build with go 1.26
Date: Tue, 05 May 2026 18:43:12 +0000
Message-ID: <516973.patch.371f9bf18c80@nixpkgs.nixlore.dev>
In-Reply-To: <516973@nixpkgs.nixlore.dev>
References: <516973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516973/commits/371f9bf18c8002b286faaca47bc737dd94c4e9ba
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/327228729
---
 pkgs/by-name/xu/xurls/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/xu/xurls/package.nix b/pkgs/by-name/xu/xurls/package.nix
index 3b9dc3f1f9c2..37bc40e05a16 100644
--- a/pkgs/by-name/xu/xurls/package.nix
+++ b/pkgs/by-name/xu/xurls/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,6 +18,14 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Bks47kusGgVsbNiLq3QxP/dhIp72HGYeMhdifFwY340=";
 
+  patches = [
+    (fetchpatch {
+      name = "go-1.26.patch";
+      url = "https://github.com/mvdan/xurls/commit/6fcda1fd6decab4a6bc49ced3b36d666cc57b7cf.patch";
+      hash = "sha256-5X2mK9Xfjmu1kaZPeut4RE3r4ku6jRDwidtzRpF5Qis=";
+    })
+  ];
+
   ldflags = [
     "-s"
     "-w"
