From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ifstate: 2.1.0 -> 2.2.0
Date: Sun, 23 Nov 2025 22:34:07 +0000
Message-ID: <464402.patch.e62a56d41d79@nixpkgs.nixlore.dev>
In-Reply-To: <464402@nixpkgs.nixlore.dev>
References: <464402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464402/commits/e62a56d41d7912212f7d3f9568a890bf7ce6b827
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ifstate.nix | 9 +--------
 pkgs/by-name/if/ifstate/package.nix           | 9 +++------
 2 files changed, 4 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
index 0528000d26ac..5bd748504f09 100644
--- a/nixos/modules/services/networking/ifstate.nix
+++ b/nixos/modules/services/networking/ifstate.nix
@@ -123,9 +123,8 @@ in
         type = lib.types.package;
         default = cfg.package.override {
           withConfigValidation = false;
-          withWireguard = false;
         };
-        defaultText = lib.literalExpression "pkgs.ifstate.override { withConfigValidation = false; withWireguard = false; }";
+        defaultText = lib.literalExpression "pkgs.ifstate.override { withConfigValidation = false; }";
         description = "The initrd IfState package to use.";
       };
 
@@ -195,12 +194,6 @@ in
     })
     (lib.mkIf initrdCfg.enable {
       assertions = [
-        {
-          assertion =
-            initrdCfg.package.passthru.features.withWireguard
-            || !(builtins.elem "wireguard" initrdInterfaceTypes);
-          message = "IfState initrd package is configured without the `wireguard` feature, but wireguard interfaces are configured. Please see the `boot.initrd.network.ifstate.package` option.";
-        }
         {
           assertion = initrdCfg.allowIfstateToDrasticlyIncreaseInitrdSize;
           message = "IfState in initrd drastically increases the size of initrd, your boot partition may be too small and/or you may have significantly fewer generations. By setting boot.initrd.network.initrd.allowIfstateToDrasticlyIncreaseInitrdSize to true, you acknowledge this fact and keep it in mind when reporting issues.";
diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
index 009461086840..1c489da78689 100644
--- a/pkgs/by-name/if/ifstate/package.nix
+++ b/pkgs/by-name/if/ifstate/package.nix
@@ -10,17 +10,16 @@
   withBpf ? false,
   withConfigValidation ? true,
   withShellColor ? false,
-  withWireguard ? true,
 }:
 
 let
-  version = "2.1.0";
+  version = "2.2.0";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "liske";
     repo = "ifstate";
     tag = version;
-    hash = "sha256-HgbaLKlWU9YL279/WKLMLC/vxwmnDhBZFdELMRyJl0Y=";
+    hash = "sha256-Q06lGGGQxJ7ntgXRzfnsJN+A/08AIOsOkz3cg2xZGr4=";
   };
   docs = stdenv.mkDerivation {
     pname = "ifstate-docs";
@@ -80,8 +79,7 @@ let
         setproctitle
       ]
       ++ lib.optional withConfigValidation jsonschema
-      ++ lib.optional withShellColor pygments
-      ++ lib.optional withWireguard wgnlpy;
+      ++ lib.optional withShellColor pygments;
 
     pythonRemoveDeps = lib.optional (!withConfigValidation) "jsonschema";
 
@@ -100,7 +98,6 @@ let
           withBpf
           withConfigValidation
           withShellColor
-          withWireguard
           ;
       };
       # needed for access in schema validaten in module
