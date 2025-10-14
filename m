From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocmPackages.rocm-tests: add linkFarm of all available rocmPackages
Date: Tue, 14 Oct 2025 16:05:20 +0000
Message-ID: <451987.patch.efabf4ba678e@nixpkgs.nixlore.dev>
In-Reply-To: <451987@nixpkgs.nixlore.dev>
References: <451987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451987/commits/efabf4ba678ec521a84489a93eb7bcc9096aada3
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this a good idea? I sometimes used the meta join as a fast way to
kick off a build of rocmPackages.*
---
 .../rocm-modules/6/rocm-tests/default.nix     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/rocm-tests/default.nix b/pkgs/development/rocm-modules/6/rocm-tests/default.nix
index 84762ff70e73..794915893917 100644
--- a/pkgs/development/rocm-modules/6/rocm-tests/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-tests/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  linkFarm,
   clr,
   ollama,
   python3Packages,
@@ -8,6 +10,22 @@
   stdenv,
 }:
 # This package exists purely to have a bunch of passthru.tests attrs
+let
+  availableRocmDrvs = lib.pipe rocmPackages [
+    (lib.mapAttrsToList (
+      name: value: {
+        inherit name;
+        evaluated = builtins.tryEval value;
+      }
+    ))
+    (builtins.filter (x: x.evaluated.success))
+    (map (x: {
+      inherit (x) name;
+      value = x.evaluated.value;
+    }))
+    (builtins.filter (x: lib.isDerivation x.value && (x.value.meta.available or true)))
+  ];
+in
 stdenv.mkDerivation {
   name = "rocm-tests";
   nativeBuildInputs = [
@@ -20,6 +38,12 @@ stdenv.mkDerivation {
       inherit rocmPackages;
       acceleration = "rocm";
     };
+    rocmPackagesDerivations = linkFarm "rocmPackagesDerivations" (
+      map (x: {
+        name = x.name;
+        path = x.value;
+      }) availableRocmDrvs
+    );
     torch = python3Packages.torch.override {
       inherit rocmPackages;
       rocmSupport = true;
