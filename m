From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] webhook: add updateScript
Date: Thu, 12 Nov 2026 17:32:18 +0000
Message-ID: <587276.patch.f1041fd5c69d@nixpkgs.nixlore.dev>
In-Reply-To: <587276@nixpkgs.nixlore.dev>
References: <587276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587276/commits/f1041fd5c69d583c0f4ef28e8a5c5e653424ec79
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webhook/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webhook/package.nix b/pkgs/by-name/we/webhook/package.nix
index 9c52f1c3f054..58edd3c3f3ef 100644
--- a/pkgs/by-name/we/webhook/package.nix
+++ b/pkgs/by-name/we/webhook/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,7 +26,10 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  passthru.tests = { inherit (nixosTests) webhook; };
+  passthru = {
+    tests = { inherit (nixosTests) webhook; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Incoming webhook server that executes shell commands";
