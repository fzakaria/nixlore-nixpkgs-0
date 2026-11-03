From: "Tom Vincent" <git@tlvince.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minuspod: 2.98.2 -> 2.101.11
Date: Tue, 03 Nov 2026 07:03:10 +0000
Message-ID: <582562.patch.eb0ed2ca3062@nixpkgs.nixlore.dev>
In-Reply-To: <582562@nixpkgs.nixlore.dev>
References: <582562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582562/commits/eb0ed2ca30621a97ea3dce4e4a81f2c8bdf5bc70
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minuspod/frontend.nix | 2 +-
 pkgs/by-name/mi/minuspod/package.nix  | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/minuspod/frontend.nix b/pkgs/by-name/mi/minuspod/frontend.nix
index 8902d00fe6d4..468b9b101efa 100644
--- a/pkgs/by-name/mi/minuspod/frontend.nix
+++ b/pkgs/by-name/mi/minuspod/frontend.nix
@@ -14,7 +14,7 @@ buildNpmPackage {
 
   nodejs = nodejs_26;
 
-  npmDepsHash = "sha256-RMOfQ6dMSa9SDI0a6tMnWrGNmjglZ5QYpZqW8XLWd/Q=";
+  npmDepsHash = "sha256-MR9ehQ5sVWip/G4tELxl4ybt4qA+YhfbVKTT5ImU3tc=";
 
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/mi/minuspod/package.nix b/pkgs/by-name/mi/minuspod/package.nix
index 1c418dfb169f..afe6bf35325d 100644
--- a/pkgs/by-name/mi/minuspod/package.nix
+++ b/pkgs/by-name/mi/minuspod/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "2.98.2";
+  version = "2.101.11";
 
   src = fetchFromGitHub {
     owner = "ttlequals0";
     repo = "MinusPod";
     tag = "v${version}";
-    hash = "sha256-VhKEUoFTgaH9LrQbU9gmzhCajbz7gSr0OPIZr8eYEmg=";
+    hash = "sha256-cvIWLZjdzoohf4VogKKXBhujHmqdE+jpo5crOtl2qWo=";
   };
 
   frontend = callPackage ./frontend.nix {
@@ -116,7 +116,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   passthru = {
     inherit frontend;
     tests.basic = nixosTests.minuspod;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [ "--subpackage=frontend" ];
+    };
   };
 
   meta = {
