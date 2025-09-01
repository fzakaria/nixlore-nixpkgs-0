From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: add uutils-coreutils package set
Date: Mon, 01 Sep 2025 22:03:36 +0000
Message-ID: <439351.patch.fd056b159702@nixpkgs.nixlore.dev>
In-Reply-To: <439351@nixpkgs.nixlore.dev>
References: <439351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439351/commits/fd056b15970201516d90970dbf80807e810aaf2e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/variants.nix | 49 +++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
index 5652c62986a9..6a21d16cc025 100644
--- a/pkgs/top-level/variants.nix
+++ b/pkgs/top-level/variants.nix
@@ -81,6 +81,55 @@ self: super: {
     else
       throw "Musl libc only supports 64-bit Linux systems, and i686-linux.";
 
+  pkgsUutils =
+    if
+      stdenv.hostPlatform.isLinux
+      && stdenv.buildPlatform.is64bit
+      && stdenv.hostPlatform == stdenv.buildPlatform
+    then
+      nixpkgsFun {
+        overlays = [
+          (self': _: {
+            pkgsUutils = self';
+          })
+        ]
+        ++ overlays;
+        localSystem = stdenv.hostPlatform;
+        config = super.config // {
+          replaceStdenv =
+            { pkgs }:
+            let
+              bintools = pkgs.wrapBintoolsWith {
+                bintools = pkgs.stdenv.cc.bintools.bintools;
+                coreutils = pkgs.uutils-coreutils;
+              };
+            in
+            pkgs.stdenv.override {
+              cc = pkgs.stdenv.cc.override {
+                coreutils = pkgs.uutils-coreutils;
+                inherit bintools;
+              };
+
+              initialPath = (lib.remove pkgs.coreutils pkgs.stdenv.initialPath) ++ [ pkgs.uutils-coreutils ];
+              allowedRequisites = lib.mapNullable (
+                rs:
+                (lib.remove [
+                  pkgs.bintools
+                  pkgs.expand-response-params
+                  pkgs.coreutils
+                ] rs)
+                ++ [
+                  pkgs.bintools
+                  pkgs.expand-response-params
+                  pkgs.uutils-coreutils
+                ]
+              ) (pkgs.stdenv.allowedRequisites or null);
+            };
+        };
+      }
+    else
+      throw "uutils only supports 64-bit Linux systems.";
+
   # Full package set with rocm on cuda off
   # Mostly useful for asserting pkgs.pkgsRocm.torchWithRocm == pkgs.torchWithRocm and similar
   pkgsRocm = nixpkgsFun {
