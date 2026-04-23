From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/nixpkgs.config: make config a proper submodule receiving all module arguments
Date: Thu, 23 Apr 2026 10:30:52 +0000
Message-ID: <512740.patch.4885770fcc4f@nixpkgs.nixlore.dev>
In-Reply-To: <512740@nixpkgs.nixlore.dev>
References: <512740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512740/commits/4885770fcc4fed0c492bf150f854715372faa7a9
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/default.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index e18817a65cea..899927fd60a2 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -115,13 +115,13 @@ let
     in
     if crossSystem0 == null || lib.systems.equals system localSystem then localSystem else system;
 
-  # Allow both:
-  # { /* the config */ } and
-  # { lib, pkgs, ... } : { /* the config */ }
-  config1 = if lib.isFunction config0 then config0 { inherit lib pkgs; } else config0;
-
   configEval = lib.evalModules {
     modules = [
+      {
+        _module.args = {
+          inherit pkgs lib;
+        };
+      }
       ./config.nix
     ] ++ (
       if _configDefinitions != null then
@@ -133,10 +133,7 @@ let
         }) _configDefinitions
       else
         [
-          {
-            _file = "nixpkgs.config";
-            config = config1;
-          }
+          (lib.modules.setDefaultModuleLocation "nixpkgs.config" config0)
         ]
     );
     class = "nixpkgsConfig";
