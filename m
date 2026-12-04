From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colmena: allow `makeHive` without pinning
Date: Fri, 04 Dec 2026 22:55:29 +0000
Message-ID: <597710.patch.1c4c91e73309@nixpkgs.nixlore.dev>
In-Reply-To: <597710@nixpkgs.nixlore.dev>
References: <597710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597710/commits/1c4c91e73309111d4bb2e7e0ac9a3e150d22b833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8bb804d43893603e8f5da2d8beda01c4c1a4f95)
---
 pkgs/by-name/co/colmena/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/colmena/package.nix b/pkgs/by-name/co/colmena/package.nix
index 747b2ae157b2..1644abc7ca8d 100644
--- a/pkgs/by-name/co/colmena/package.nix
+++ b/pkgs/by-name/co/colmena/package.nix
@@ -44,6 +44,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     # We guarantee CLI and Nix API stability for the same minor version
     apiVersion = builtins.concatStringsSep "." (lib.take 2 (lib.splitVersion finalAttrs.version));
+
+    makeHive =
+      rawHive:
+      import "${finalAttrs.src}/src/nix/hive/eval.nix" {
+        inherit rawHive;
+        hermetic = true;
+      };
   };
 
   meta = {
