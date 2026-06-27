From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sat, 27 Jun 2026 20:00:04 +0000
Message-ID: <536109.patch.3853be128833@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109/commits/3853be128833a05cfefeca2c844ab588f9d9a65f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 9e6931d4d788..985c5d2325ba 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -79,7 +79,7 @@ rec {
       // (removeAttrs args (builtins.attrNames (builtins.functionArgs wrapAppImage)))
     );
 
-  wrapType2 =
+  wrapType2 = lib.makeOverridable (
     args@{
       src,
       extraPkgs ? pkgs: [ ],
@@ -108,9 +108,13 @@ rec {
             (lib.remove "src")
             (removeAttrs args)
           ]
+          // {
+            overrideAppImage = f: wrapType2 (args // (if lib.isFunction f then f args else f));
+          }
           // args.passthru or { };
       }
-    );
+    )
+  );
 
   defaultFhsEnvArgs = {
     # Most of the packages were taken from the Steam chroot
