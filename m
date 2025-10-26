From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] yarn2nix-moretea: lib.flatten map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:12:42 +0000
Message-ID: <455788.patch.64c8f4d63a8f@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/64c8f4d63a8f9f57bcb1f9765819ddbc52318a89
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn2nix-moretea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yarn2nix-moretea/default.nix b/pkgs/development/tools/yarn2nix-moretea/default.nix
index 9b0aca26bbd0..cd1b0f56ec95 100644
--- a/pkgs/development/tools/yarn2nix-moretea/default.nix
+++ b/pkgs/development/tools/yarn2nix-moretea/default.nix
@@ -333,7 +333,7 @@ rec {
       baseName = unlessNull name "${safeName}-${version}";
 
       workspaceDependenciesTransitive = lib.unique (
-        (lib.flatten (map (dep: dep.workspaceDependencies) workspaceDependencies)) ++ workspaceDependencies
+        (lib.concatMap (dep: dep.workspaceDependencies) workspaceDependencies) ++ workspaceDependencies
       );
 
       deps = mkYarnModules {
