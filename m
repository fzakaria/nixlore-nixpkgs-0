From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] wl-kbptr: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:18:56 +0000
Message-ID: <590018.patch.3503ae835721@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/3503ae835721644f6fb0bede7ae4c9fd06928eab
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags carry a prefix (v0.4.1) but gitUpdater defaults to no prefix, so it keeps no tag (it only keeps tags that start with a digit) and the update script exits 1. Pass rev-prefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/wl/wl-kbptr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-kbptr/package.nix b/pkgs/by-name/wl/wl-kbptr/package.nix
index 11e58ed2b897..a7c1fba5db41 100644
--- a/pkgs/by-name/wl/wl-kbptr/package.nix
+++ b/pkgs/by-name/wl/wl-kbptr/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
