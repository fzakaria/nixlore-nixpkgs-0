From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] litestream: add konradmalik to maintainers
Date: Fri, 24 Jul 2026 12:29:16 +0000
Message-ID: <545223.patch.fe72f7a7a709@nixpkgs.nixlore.dev>
In-Reply-To: <545223@nixpkgs.nixlore.dev>
References: <545223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545223/commits/fe72f7a7a7099175c20918de263bef2e0bd2c8b9
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestream/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index cbbb80ba2b00..f39669e02425 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+  testers,
 }:
 buildGoModule (finalAttrs: {
   pname = "litestream";
@@ -23,13 +24,25 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Ms33rbFjsWzGbLy9v6kFGl6b62QQI4XAZ4wr73g5udw=";
 
-  passthru.tests = { inherit (nixosTests) litestream; };
+  # httptest servers in tests
+  __darwinAllowLocalNetworking = true;
+
+  passthru.tests = {
+    inherit (nixosTests) litestream;
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "litestream version";
+    };
+  };
 
   meta = {
     description = "Streaming replication for SQLite";
     mainProgram = "litestream";
     license = lib.licenses.asl20;
     homepage = "https://litestream.io/";
-    maintainers = with lib.maintainers; [ fbrs ];
+    maintainers = with lib.maintainers; [
+      fbrs
+      konradmalik
+    ];
   };
 })
