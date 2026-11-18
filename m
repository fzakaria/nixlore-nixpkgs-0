From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] sniffcrack: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:11 +0000
Message-ID: <590011.patch.db7b7c434c2c@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/db7b7c434c2c92480e12f973e2e4efb68802d5de
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/sn/sniffcrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/sniffcrack/package.nix b/pkgs/by-name/sn/sniffcrack/package.nix
index 69de30cf8ccf..d4d3216197e4 100644
--- a/pkgs/by-name/sn/sniffcrack/package.nix
+++ b/pkgs/by-name/sn/sniffcrack/package.nix
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     vulkan-loader
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Linux Wi-Fi assessment tool for WPA/WPA2 handshake capture and password auditing";
