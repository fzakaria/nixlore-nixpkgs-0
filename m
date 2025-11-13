From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prometheus-pushgateway: Add versionCheckHook
Date: Thu, 13 Nov 2025 16:27:44 +0000
Message-ID: <461299.patch.73dfc66c6b19@nixpkgs.nixlore.dev>
In-Reply-To: <461299@nixpkgs.nixlore.dev>
References: <461299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461299/commits/73dfc66c6b19e9b127e8be1d8a6faf89c707eb43
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-pushgateway/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-pushgateway/package.nix b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
index ddf5cab71bb8..4a99a7435d2a 100644
--- a/pkgs/by-name/pr/prometheus-pushgateway/package.nix
+++ b/pkgs/by-name/pr/prometheus-pushgateway/package.nix
@@ -3,8 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
-  testers,
-  prometheus-pushgateway,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -32,11 +31,13 @@ buildGoModule rec {
 
   passthru.tests = {
     inherit (nixosTests.prometheus) pushgateway;
-    version = testers.testVersion {
-      package = prometheus-pushgateway;
-    };
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Allows ephemeral and batch jobs to expose metrics to Prometheus";
     mainProgram = "pushgateway";
