From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goat: 0-unstable-2024-07-31 -> 0.1
Date: Fri, 21 Nov 2025 16:57:52 +0000
Message-ID: <463808.patch.09cf4afac345@nixpkgs.nixlore.dev>
In-Reply-To: <463808@nixpkgs.nixlore.dev>
References: <463808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463808/commits/09cf4afac345cc4fb0fa42d9dabacfa6dc8b6223
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: R. Ryantm <ryantm-bot@ryantm.com>
---
 pkgs/by-name/go/goat/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/goat/package.nix b/pkgs/by-name/go/goat/package.nix
index 77c1e61605f3..0e364e22cfd1 100644
--- a/pkgs/by-name/go/goat/package.nix
+++ b/pkgs/by-name/go/goat/package.nix
@@ -5,27 +5,28 @@
   nix-update-script,
 }:
 
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "goat";
-  version = "0-unstable-2024-07-31"; # Upstream currently isn't doing tags/releases.
+  version = "0.1";
 
   src = fetchFromGitHub {
     owner = "blampe";
     repo = "goat";
-    rev = "177de93b192b8ffae608e5d9ec421cc99bf68402";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-/DR6RN7dCROp18P7dgm4DMppwdtYl0AOVNMEtXz8ldk=";
   };
 
   vendorHash = "sha256-24YllmSUzRcqWbJ8NLyhsJaoGG2+yE8/eXX6teJ1nV8=";
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Go ASCII Tool. Render ASCII art as SVG diagrams";
     homepage = "https://github.com/blampe/goat";
+    changelog = "https://github.com/blampe/goat/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ katexochen ];
     mainProgram = "goat";
     platforms = lib.platforms.unix;
   };
-}
+})
