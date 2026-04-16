From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: 2.17.2 -> 2.17.3
Date: Thu, 16 Apr 2026 10:15:17 +0000
Message-ID: <510548.patch.e71c7702e012@nixpkgs.nixlore.dev>
In-Reply-To: <510548@nixpkgs.nixlore.dev>
References: <510548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510548/commits/e71c7702e012dbc4feb38196520b2cde01ba9c84
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/muety/wakapi/compare/2.17.2...2.17.3
Changelog: https://github.com/muety/wakapi/releases/tag/2.17.3
---
 pkgs/by-name/wa/wakapi/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index 6ebf57d2f7dc..5956ca98d70a 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.17.2";
+  version = "2.17.3";
 in
 buildGoLatestModule {
   pname = "wakapi";
@@ -16,10 +16,10 @@ buildGoLatestModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-UK6m8d+Yf5JQgDV/TdPpQ9TL2Y4aG4tR/WOP11IFzfg=";
+    hash = "sha256-kbh9YoD5Z4YoYsRCKxL7meHtjsfAKRXXKYvdVCrym/k=";
   };
 
-  vendorHash = "sha256-oXHTb7DLwWa/qOMSn3EhMTnDeUm1bIVGvuJzcxkiPF0=";
+  vendorHash = "sha256-jD8A28dgJs9CLB4Md8y8D9m1/BobzjIa4VoetYqU+y4=";
 
   # Not a go module required by the project, contains development utilities
   excludedPackages = [ "scripts" ];
@@ -40,8 +40,14 @@ buildGoLatestModule {
       skippedTests = [
         # Skip tests that require network access
         "TestLoginHandlerTestSuite"
-        "Test_Load_OidcProviders"
+        "TestLoadOidcProviders"
         "TestUser_MinDataAge"
+        "TestPublicNetUrl"
+        "TestConfigTestSuite"
+        "TestWakatimeRelayMiddlewareTestSuite"
+        "TestServeHTTP_SkipNonPost"
+        "TestWakatimeUtils"
+        "TestWakatimeImporterTestSuite/TestCheckUrl"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
