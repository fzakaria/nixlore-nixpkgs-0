From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] temporal-ui-server: add nixosTests.temporal to passthru.tests
Date: Sat, 04 Jul 2026 10:29:19 +0000
Message-ID: <538339.patch.9ea57d8b8ee2@nixpkgs.nixlore.dev>
In-Reply-To: <538339@nixpkgs.nixlore.dev>
References: <538339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538339/commits/9ea57d8b8ee266329460d27b0a699c9bda7bebc9
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-ui-server/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
index 4f681cba6af2..a2f5f54522e2 100644
--- a/pkgs/by-name/te/temporal-ui-server/package.nix
+++ b/pkgs/by-name/te/temporal-ui-server/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   nix-update-script,
+  nixosTests,
   versionCheckHook,
 }:
 
@@ -27,7 +28,12 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) temporal;
+    };
+  };
 
   meta = {
     changelog = "https://github.com/temporalio/ui-server/releases/tag/${finalAttrs.src.tag}";
