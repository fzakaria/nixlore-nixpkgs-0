From: "Zoe Zuser" <mel@mzero.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/38] nixos: add nixpkgs.scopedOverlays option (#254)
Date: Wed, 06 May 2026 22:22:41 +0000
Message-ID: <517462.patch.bd26b5e5f07a@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/bd26b5e5f07a81006cd9103abb95fee9fa34a780
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so we can add overlays that apply within configurations without
effecting the base nixpkgs
---
 nixos/modules/misc/nixpkgs.nix | 49 +++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index dcb05e349197..11e757a991af 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -104,8 +104,36 @@ let
           ;
       };
 
-  finalPkgs = if opt.pkgs.isDefined then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;
+  overlayedPkgs = if opt.pkgs.isDefined then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;
+  splicedPackages = overlayedPkgs.__splicedPackages;
 
+  finalPkgs = if (cfg.scopedOverlays or [ ]) == [ ] then splicedPackages else
+    let
+      # cribbed of lib.makeScope
+      withScope = base: extension:
+        let
+          self = packages self // scope;
+          packages = self: extension self base;
+          scope = {
+            inherit extension packages;
+
+            newScope = scope: base.newScope (self // scope);
+
+            callPackage = self.newScope {};
+            callPackages = base.callPackagesWith self;
+            callPackageWith = autoArgs: base.callPackageWith (self // autoArgs);
+            callPackagesWith = autoArgs: base.callPackagesWith (self // autoArgs);
+
+            appendOverlays = fs: withScope (base.appendOverlays fs) extension;
+            extend = f: self.appendOverlays [f];
+
+            overrideScope = f: lib.makeScope base.newScope (lib.extends f packages);
+            appendOverlaysToScope = fs: withScope base (lib.composeManyExtensions ([extension] ++ fs));
+            extendScope = f: self.appendOverlaysToScope [f];
+          };
+        in base // self;
+    in
+    withScope splicedPackages (lib.composeManyExtensions cfg.scopedOverlays);
 in
 
 {
@@ -197,6 +225,25 @@ in
       '';
     };
 
+    scopedOverlays = lib.mkOption {
+      default = [];
+      example = lib.literalExpression
+        ''
+          [
+            (self: super: {
+              # Log commands run in builds of configuration files
+              runCommand = name: args: text: super.runCommand name args '''
+                set +x
+                ''${text}
+              ''';
+          ]
+        '';
+      type = lib.types.listOf overlayType;
+      description = ''
+        List of overlays to apply in a new scope after `nixpkgs.overlays` is applied accessed trough the `pgks` module argument.
+      '';
+    };
+
     hostPlatform = lib.mkOption {
       type = lib.types.either lib.types.str lib.types.attrs; # TODO utilize lib.systems.parsedPlatform
       example = {
