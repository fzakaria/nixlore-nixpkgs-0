From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine-{staging,wayland}: Simplify definitions
Date: Sat, 07 Feb 2026 04:08:30 +0000
Message-ID: <487834.patch.529d3bc5ced3@nixpkgs.nixlore.dev>
In-Reply-To: <487834@nixpkgs.nixlore.dev>
References: <487834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487834/commits/529d3bc5ced331916f69d16bcf56c5c842183b47
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are actually just mere aliases for things we already have, so let'
redefine them more simply accordingly.

Not moving to `aliases.nix` yet because that is a separate policy
decision, and I want to backport this.
---
 pkgs/top-level/all-packages.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1504c640c65..c4d37e68a662 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12880,17 +12880,9 @@ with pkgs;
   wine = winePackages.full;
   wine64 = wine64Packages.full;
 
-  wine-staging = lowPrio (
-    winePackages.full.override {
-      wineRelease = "staging";
-    }
-  );
+  wine-staging = lowPrio winePackages.stagingFull;
 
-  wine-wayland = lowPrio (
-    winePackages.full.override {
-      x11Support = false;
-    }
-  );
+  wine-wayland = lowPrio winePackages.waylandFull;
 
   inherit (callPackage ../servers/web-apps/wordpress { })
     wordpress
