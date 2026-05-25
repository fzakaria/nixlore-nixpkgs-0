From: "LordMZTE" <lord@mzte.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotatui: enable cover-art feature
Date: Mon, 25 May 2026 16:02:49 +0000
Message-ID: <524078.patch.ff22c1a13775@nixpkgs.nixlore.dev>
In-Reply-To: <524078@nixpkgs.nixlore.dev>
References: <524078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524078/commits/ff22c1a137752a95feb9e4cc1273bef90e1d0f5c
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 0.38.3, spotatui supports showing cover art via
`ratatui-image` (using Sixel/Kitty) if enabled using the `cover-art`
Cargo feature.  This enables that feature, because it incurs no extra
dependencies, except those pulled in by Cargo.
---
 pkgs/by-name/sp/spotatui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotatui/package.nix b/pkgs/by-name/sp/spotatui/package.nix
index 8d68b45d0a40..3cf7d9ec5674 100644
--- a/pkgs/by-name/sp/spotatui/package.nix
+++ b/pkgs/by-name/sp/spotatui/package.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildNoDefaultFeatures = true;
   buildFeatures = [
+    "cover-art"
     "discord-rpc"
     "mpris"
     "streaming"
