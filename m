From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/34] factorio: flatten map -> concatMap
Date: Sun, 26 Oct 2025 11:13:11 +0000
Message-ID: <455788.patch.fba43122e111@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/fba43122e11102570a5341fe2d452e418ad72651
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/utils.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/utils.nix b/pkgs/by-name/fa/factorio/utils.nix
index c22d3ea3f499..835394c7fd7d 100644
--- a/pkgs/by-name/fa/factorio/utils.nix
+++ b/pkgs/by-name/fa/factorio/utils.nix
@@ -3,7 +3,7 @@
 { lib, stdenv }:
 let
   inherit (lib)
-    flatten
+    concatMap
     head
     optionals
     optionalString
@@ -18,7 +18,7 @@ in
     mods: modsDatFile: # a list of mod derivations
     let
       recursiveDeps = modDrv: [ modDrv ] ++ map recursiveDeps modDrv.deps;
-      modDrvs = unique (flatten (map recursiveDeps mods));
+      modDrvs = unique (concatMap recursiveDeps mods);
     in
     stdenv.mkDerivation {
       name = "factorio-mod-directory";
