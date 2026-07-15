From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] writeTextFile: move default lists to higher scope
Date: Wed, 15 Jul 2026 02:09:36 +0000
Message-ID: <542035.patch.067ef31e04b7@nixpkgs.nixlore.dev>
In-Reply-To: <542035@nixpkgs.nixlore.dev>
References: <542035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542035/commits/067ef31e04b759e5e8445ecd8519efe5818dd577
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 5717eecc500e..8ae8c197eee6 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -106,6 +106,14 @@ rec {
     ];
 
     extendDrvArgs =
+      let
+        defaultPassAsFile = [ "text" ];
+        removedDerivationNames = [
+          "passAsFile"
+          "meta"
+          "passthru"
+        ];
+      in
       finalAttrs:
       {
         name,
@@ -140,7 +148,7 @@ rec {
               Ensure that the path starts with a / and specifies at least the filename.
             '';
           destination;
-        passAsFile = [ "text" ] ++ derivationArgs.passAsFile or [ ];
+        passAsFile = defaultPassAsFile ++ derivationArgs.passAsFile or [ ];
 
         buildCommand = ''
           target=$out$destination
@@ -171,11 +179,7 @@ rec {
           // derivationArgs.meta or { };
         passthru = passthru // derivationArgs.passthru or { };
       }
-      // removeAttrs derivationArgs [
-        "passAsFile"
-        "meta"
-        "passthru"
-      ];
+      // removeAttrs derivationArgs removedDerivationNames;
 
     # `writeTextFile`'s set pattern doesn't have ellipses.
     inheritFunctionArgs = false;
