From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos: accept nixosVersionSuffix
Date: Fri, 30 Oct 2026 12:51:09 +0000
Message-ID: <580966.patch.a6873847b456@nixpkgs.nixlore.dev>
In-Reply-To: <580966@nixpkgs.nixlore.dev>
References: <580966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580966/commits/a6873847b456c9ae6d3bf2985d3cedfa779713e9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/default.nix b/nixos/default.nix
index f87dd9a93365..15ba3a302182 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -4,13 +4,26 @@
   # This should only be used for special arguments that need to be evaluated when resolving module structure (like in imports).
   # For everything else, there's _module.args.
   specialArgs ? { },
+  nixosVersionSuffix ? null,
 }:
 
 let
 
   eval = import ./lib/eval-config.nix {
     inherit system specialArgs;
-    modules = [ configuration ];
+    modules = [
+      configuration
+    ]
+    ++ (
+      if nixosVersionSuffix == null then
+        [ ]
+      else
+        [
+          ({ lib, ... }: {
+            system.nixos.versionSuffix = lib.mkDefault nixosVersionSuffix;
+          })
+        ]
+    );
   };
 
 in
