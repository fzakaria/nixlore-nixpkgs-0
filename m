From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eval-config.nix: remove a no-op extendModules
Date: Tue, 07 Jul 2026 05:39:16 +0000
Message-ID: <539159.patch.2b15e0e460d9@nixpkgs.nixlore.dev>
In-Reply-To: <539159@nixpkgs.nixlore.dev>
References: <539159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539159/commits/2b15e0e460d926884904cd0c5163031777e3925f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/eval-config.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index 4c7b0ba9ed1d..0e93d96c42b8 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -104,10 +104,11 @@ let
     in
     locatedModules ++ legacyModules;
 
-  noUserModules = evalModulesMinimal {
+  nixosWithUserModules = evalModulesMinimal {
     inherit prefix specialArgs;
     modules =
       baseModules
+      ++ allUserModules
       ++ extraModules
       ++ [
         pkgsModule
@@ -120,7 +121,6 @@ let
     config = {
       _module.args = {
         inherit
-          noUserModules
           baseModules
           extraModules
           modules
@@ -129,8 +129,6 @@ let
     };
   };
 
-  nixosWithUserModules = noUserModules.extendModules { modules = allUserModules; };
-
   withExtraAttrs =
     configuration:
     configuration
