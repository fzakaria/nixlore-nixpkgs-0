From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nezha-agent: 2.4.0 -> 2.5.0
Date: Sat, 05 Dec 2026 03:31:10 +0000
Message-ID: <597782.patch.44fc80a6900c@nixpkgs.nixlore.dev>
In-Reply-To: <597782@nixpkgs.nixlore.dev>
References: <597782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597782/commits/44fc80a6900cf7edcf8a8a8e075cdf37b322e71c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nezhahq/agent/releases/tag/v2.5.0
(cherry picked from commit 5cff8cfd7b6916c7eedb8c48e7b3c0fcd02d1f38)
---
 pkgs/by-name/ne/nezha-agent/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index d1afa0a4224f..40a784c0fa56 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HiR2D+EiYB4N3HbzGz7W2v5RVq19ph22dyyBr4eCltI=";
+    hash = "sha256-DW82DWoUTPfT/yGiim++uAwBpOdIZpgs1bo9DKKtjzY=";
   };
 
-  vendorHash = "sha256-KDPTFTY8T9igj0FvDym2byzrUxQeUhbxn03ua3L8nNQ=";
+  vendorHash = "sha256-/P2emb7AgKQz7tOnnsKm5udmxduqgdbYB97x6QkdDBU=";
 
   ldflags = [
     "-s"
@@ -39,6 +39,8 @@ buildGoModule (finalAttrs: {
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # os/user.Current() cannot resolve the Nix build UID
         "TestTask_RejectsMalformedFrame_OpOnlyCommandsUseLegacyBehavior/list_falls_back_to_home_directory"
+        # macOS system certificate verification (trustd) is unavailable in the Nix sandbox (OSStatus -26276)
+        "TestUTLSRoundTripperRejectsUntrustedServerCertificate"
       ];
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
@@ -67,7 +69,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Agent of Nezha Monitoring";
     homepage = "https://github.com/nezhahq/agent";
-    license = lib.licenses.asl20;
+    license = lib.licenses.wtfpl;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "nezha-agent";
   };
