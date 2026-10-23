From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nezha-agent: 2.3.5 -> 2.4.0
Date: Fri, 23 Oct 2026 04:39:53 +0000
Message-ID: <577661.patch.c603fc87f2af@nixpkgs.nixlore.dev>
In-Reply-To: <577661@nixpkgs.nixlore.dev>
References: <577661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577661/commits/c603fc87f2afc08b5f9ff04988bb115e503c9117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab4f3799a5f5f0483d9f87c3620042854a247970)
---
 pkgs/by-name/ne/nezha-agent/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index d6ca7faa5118..d1afa0a4224f 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.3.5";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8rrzMaaY8DZecaY6JNyvBJVVPH02Y6ghaVJBInTViBY=";
+    hash = "sha256-HiR2D+EiYB4N3HbzGz7W2v5RVq19ph22dyyBr4eCltI=";
   };
 
-  vendorHash = "sha256-hgYeFu7oo5dW1/rBgybVjY25EDdVnL9xmzXpfvLU4/c=";
+  vendorHash = "sha256-KDPTFTY8T9igj0FvDym2byzrUxQeUhbxn03ua3L8nNQ=";
 
   ldflags = [
     "-s"
@@ -25,6 +25,8 @@ buildGoModule (finalAttrs: {
     "-X main.arch=${stdenv.hostPlatform.system}"
   ];
 
+  # some tests bind to localhost
+  __darwinAllowLocalNetworking = true;
   checkFlags =
     let
       # Skip tests that require network access
@@ -33,6 +35,10 @@ buildGoModule (finalAttrs: {
         "TestGeoIPApi"
         "TestFetchGeoIP"
         "TestCloudflareDetection"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # os/user.Current() cannot resolve the Nix build UID
+        "TestTask_RejectsMalformedFrame_OpOnlyCommandsUseLegacyBehavior/list_falls_back_to_home_directory"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
