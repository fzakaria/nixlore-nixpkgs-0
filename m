From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] arp-scan-rs: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:18:50 +0000
Message-ID: <590018.patch.054d1130719d@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/054d1130719d3d9bcbafac27119e36b471349d86
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags are v-prefixed (v0.15.1) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/ar/arp-scan-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arp-scan-rs/package.nix b/pkgs/by-name/ar/arp-scan-rs/package.nix
index 5fbeba85d988..f955dcf8e13e 100644
--- a/pkgs/by-name/ar/arp-scan-rs/package.nix
+++ b/pkgs/by-name/ar/arp-scan-rs/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "ARP scan tool for fast local network scans";
