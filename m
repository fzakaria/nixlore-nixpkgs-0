From: "Giang (Zach) Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Apply suggestions from code review
Date: Tue, 04 Nov 2025 01:14:25 +0000
Message-ID: <458304.patch.7b4743d93438@nixpkgs.nixlore.dev>
In-Reply-To: <458304@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304/commits/7b4743d93438d1edbe8280a97f248b84a3e3ee50
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: june <me@koi.rip>
---
 pkgs/by-name/rl/rlib-rig/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rl/rlib-rig/package.nix b/pkgs/by-name/rl/rlib-rig/package.nix
index 41a9f4dc4b4f..3c4233349666 100644
--- a/pkgs/by-name/rl/rlib-rig/package.nix
+++ b/pkgs/by-name/rl/rlib-rig/package.nix
@@ -21,11 +21,14 @@ rustPlatform.buildRustPackage rec {
   # Testing requires additional dependencies not installable with Nix alone
   doCheck = false;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "The R Installation Manager";
     homepage = "https://github.com/r-lib/rig";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ giang ];
     mainProgram = "rig";
+    platforms = lib.platforms.unix;
   };
 }
