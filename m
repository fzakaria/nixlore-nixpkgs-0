From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] appimageTools: inject `$appimageContents` shell var to `extraInstallCommands` to prevent stale override
Date: Sat, 27 Jun 2026 20:00:05 +0000
Message-ID: <536109.patch.39e2a5016028@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109/commits/39e2a50160286296877ca7ce07632cefc43dc868
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 29 ++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 985c5d2325ba..28c80fd48f5e 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -83,22 +83,26 @@ rec {
     args@{
       src,
       extraPkgs ? pkgs: [ ],
+      extraInstallCommands ? "",
       ...
     }:
+    let
+      appimageContents = extract (
+        lib.filterAttrs (
+          key: value:
+          builtins.elem key [
+            "pname"
+            "version"
+            "src"
+          ]
+        ) args
+      );
+    in
     wrapAppImage (
       args
       // {
         inherit extraPkgs;
-        src = extract (
-          lib.filterAttrs (
-            key: value:
-            builtins.elem key [
-              "pname"
-              "version"
-              "src"
-            ]
-          ) args
-        );
+        src = appimageContents;
 
         # passthru src to make nix-update work
         # hack to keep the origin position (unsafeGetAttrPos)
@@ -109,10 +113,15 @@ rec {
             (removeAttrs args)
           ]
           // {
+            inherit appimageContents;
             overrideAppImage = f: wrapType2 (args // (if lib.isFunction f then f args else f));
           }
           // args.passthru or { };
       }
+      // lib.optionalAttrs (args ? extraInstallCommands) {
+        extraInstallCommands =
+          lib.toShellVar "appimageContents" appimageContents + "\n" + extraInstallCommands;
+      }
     )
   );
 
