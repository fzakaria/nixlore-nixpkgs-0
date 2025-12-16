From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ir-lv2: remove mainProgram
Date: Tue, 16 Dec 2025 15:27:35 +0000
Message-ID: <471384.patch.a60c3bad218f@nixpkgs.nixlore.dev>
In-Reply-To: <471384@nixpkgs.nixlore.dev>
References: <471384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471384/commits/a60c3bad218f79fe79aecfefc456be32bb52ed26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mainProgram was set in a treewide effort but does not actually
reflect the main program.

From
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:

meta.mainProgram must be set to the name of the executable which
facilitates the primary function or purpose of the package.

Packages which are not primarily used for a single executable do not need to set meta.mainProgram.

(cherry picked from commit abbc5dfdae6450bb4b5ee23b6d54c6c7b82b8076)
---
 pkgs/by-name/ir/ir-lv2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
index 02d5adce0b7f..4cf18e18afbf 100644
--- a/pkgs/by-name/ir/ir-lv2/package.nix
+++ b/pkgs/by-name/ir/ir-lv2/package.nix
@@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
-    mainProgram = "convert4chan";
   };
 })
