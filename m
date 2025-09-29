From: "iljod" <iljod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.8 -> 2.4.9
Date: Mon, 29 Sep 2025 20:45:14 +0000
Message-ID: <446014.c3348992355@nixpkgs.nixlore.dev>
In-Reply-To: <446014@nixpkgs.nixlore.dev>
References: <446014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446014#issuecomment-3348992355
X-GitHub-Login: iljod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is an old diff I used on my flake from the git history, and then it perfectly worked (this was on an old branch and PR here, that I messed up due to git squashing wrong!)

```diff
diff --git a/flake.nix b/flake.nix
--- a/flake.nix
+++ b/flake.nix
@@ -53,6 +53,9 @@
     chaotic = {
       url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
     };
+    vagrant-pr = {
+      url = "github:NixOS/nixpkgs/pull/445249/head";
+    };
   };
 
   outputs = {
@@ -64,6 +67,7 @@
     nvim-config,
     zen-browser,
     chaotic,
+    vagrant-pr,
     ...
   } @ inputs: let
     inherit (nixpkgs) lib;
@@ -117,21 +121,36 @@
     };
 
-    pkgsFor = forAllSystems (system:
-      import nixpkgs {
-        inherit system;
-        config = {
-          allowUnfree = true;
-          permittedInsecurePackages = [];
-        };
-      });
+    pkgsFor = forAllSystems (
+      system:
+        import nixpkgs {
+          inherit system;
+          config = {
+            allowUnfree = true;
+            permittedInsecurePackages = [];
+          };
+          overlays = [
+            # Overlay to use Vagrant from the PR
+            (final: prev: {
+              vagrant =
+                (import vagrant-pr {
+                  inherit system;
+                  config = {
+                    allowUnfree = true;
+                    permittedInsecurePackages = [];
+                  };
+                }).vagrant;
+            })
+          ];
+        }
+    );

@@ -147,6 +166,8 @@
               i18n.defaultLocale = hostConfig.locale;
               console.keyMap = lib.mkDefault hostConfig.keymap;
               _module.args = {inherit inputs;};
+              nixpkgs.pkgs = pkgsFor.${hostConfig.system};
             }
`` 


And this produced perfect working vagrant back then, and then I even swapped it out for this PR, and that also worked
And then the pr got merged, and even when changing nothing the rebuilds did start to fail...
Idk where it went wrong
