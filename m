From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "wrapGAppsNoGuiHook: fix cross usage"
Date: Sat, 20 Dec 2025 07:27:56 +0000
Message-ID: <472628.patch.c72b1c1aabda@nixpkgs.nixlore.dev>
In-Reply-To: <472628@nixpkgs.nixlore.dev>
References: <472628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472628/commits/c72b1c1aabda96757fa0532411b02c6e2b968bac
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 08b7d845bb617d9add7ba1b8a102cc2b8777ab8a.

The referenced commit causes `bin/$p` and `bin/.$p-wrapped` to be built
for mismatched architecture (build platform and host platform, respectively)
for at least the following packages:
- `pkgsCross.aarch64-multiplatform.dialect`
- `pkgsCross.aarch64-multiplatform.networkd-dispatcher`
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1ad51ba358c..3016837a7882 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -918,7 +918,7 @@ with pkgs;
   };
 
   wrapGAppsNoGuiHook = callPackage ../build-support/setup-hooks/wrap-gapps-hook {
-    makeWrapper = buildPackages.makeBinaryWrapper;
+    makeWrapper = makeBinaryWrapper;
   };
 
   separateDebugInfo = makeSetupHook {
