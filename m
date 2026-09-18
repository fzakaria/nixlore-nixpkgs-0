From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] rocmPackages: use lib.genAttrs
Date: Fri, 18 Sep 2026 18:58:44 +0000
Message-ID: <564688.patch.5fd0bc107ed3@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/5fd0bc107ed306d6a0e1b20803512ca03e85f31a
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/default.nix b/pkgs/development/rocm-modules/default.nix
index 0fb398078995..b9617499a66a 100644
--- a/pkgs/development/rocm-modules/default.nix
+++ b/pkgs/development/rocm-modules/default.nix
@@ -313,12 +313,7 @@ let
     );
 in
 outer
-// builtins.listToAttrs (
-  map (arch: {
-    name = arch;
-    value = scopeForArches [ arch ];
-  }) outer.clr.gpuTargets
-)
+// lib.genAttrs outer.clr.gpuTargets (arch: scopeForArches [ arch ])
 // {
   gfx9 = scopeForArches [
     "gfx906"
