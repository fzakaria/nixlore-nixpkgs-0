From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/29] streamNixShellImage: accept test reliance on mkPackage internals for now
Date: Sat, 11 Apr 2026 15:42:02 +0000
Message-ID: <509008.patch.2735074138e2@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/2735074138e2eaa1bbdcb52973fd401ffa578749
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/examples.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 074e37b61d8c..4a760bf7d28a 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -52,6 +52,17 @@ let
       '')
     ];
 
+  # TODO: Base this on `devShell` attribute provided by the package, instead
+  #       of prying the internals.
+  #       Context: https://github.com/NixOS/nix/issues/7501
+  getGuts =
+    drvPkg:
+    drvPkg
+    // {
+      inherit (drvPkg.internals) drvAttrs;
+      outputs = drvPkg.internals.setup.outputs or [ "out" ];
+    };
+
   nginxArguments =
     let
       nginxPort = "80";
@@ -699,7 +710,7 @@ rec {
     fakeRootCommands = ''
       mkdir -p ./home/alice
       chown 1000 ./home/alice
-      ln -s ${
+      ln -s ${getGuts (
         pkgs.hello.overrideAttrs (
           finalAttrs: prevAttrs: {
             # A unique `hello` to make sure that it isn't included via another mechanism by accident.
@@ -713,7 +724,7 @@ rec {
             };
           }
         )
-      } ./hello
+      )} ./hello
     '';
   };
 
@@ -896,7 +907,7 @@ rec {
   nix-shell-basic = streamNixShellImage {
     name = "nix-shell-basic";
     tag = "latest";
-    drv = pkgs.hello;
+    drv = getGuts pkgs.hello;
   };
 
   nix-shell-hook = streamNixShellImage {
@@ -999,7 +1010,7 @@ rec {
   nix-shell-build-derivation = streamNixShellImage {
     name = "nix-shell-build-derivation";
     tag = "latest";
-    drv = pkgs.hello;
+    drv = getGuts pkgs.hello;
     run = ''
       buildDerivation
       $out/bin/hello
