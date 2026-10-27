From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/78] rocmPackages: 7.2.4 -> 10.1
Date: Tue, 27 Oct 2026 04:27:16 +0000
Message-ID: <579527.patch.903a74066f3b@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/903a74066f3b33a34b96d91ef560de13a247c80f
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the ROCm 10.1 scope the default: rocmPackages is now
rocmPackages_10, which stays a concrete attribute (rocm-modules/10/,
like rocm-modules/6 before it) so it also exists with allowAliases =
false.

Every rocmPackages derivation is identical to the corresponding
rocmPackages_10 derivation before this commit, including the
per-architecture scopes.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d980af6b639..4676ebc853c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1817,8 +1817,7 @@ with pkgs;
     dubCheckHook
     ;
 
-  rocmPackages = recurseIntoAttrs (callPackage ../development/rocm-modules { });
-  # Kept out of Hydra until the default ROCm scope switches.
+  rocmPackages = recurseIntoAttrs rocmPackages_10;
   rocmPackages_10 = callPackage ../development/rocm-modules/10 { };
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
