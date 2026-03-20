From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-csp-collector: 0.0.17-unstable-2025-11-24 -> 0.0.17
Date: Fri, 20 Mar 2026 19:52:00 +0000
Message-ID: <501729.patch.14c0e8b759c2@nixpkgs.nixlore.dev>
In-Reply-To: <501729@nixpkgs.nixlore.dev>
References: <501729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501729/commits/14c0e8b759c294083fd45892b8ecea09fda96d2e
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-csp-collector/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
index 8ca56da69489..e7158b9f2a91 100644
--- a/pkgs/by-name/go/go-csp-collector/package.nix
+++ b/pkgs/by-name/go/go-csp-collector/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  go_1_26,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
@@ -7,18 +8,18 @@
   nixosTests,
 }:
 
-buildGoModule (finalAttrs: {
+buildGoModule.override { go = go_1_26; } (finalAttrs: {
   pname = "go-csp-collector";
-  version = "0.0.17-unstable-2025-11-24";
+  version = "0.0.17";
 
   src = fetchFromGitHub {
     owner = "jacobbednarz";
     repo = "go-csp-collector";
-    rev = "c997e31172ed2d785fc960296b826a9587bd5de9";
-    hash = "sha256-ZfE8xa+og14dlUmvYfatecSdrhmuMbFFNTw5RZ3ZHXU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NuJM7MneCptlmX0NV7c/7T1E5xhzM8Z59xNwEEGVuHM=";
   };
 
-  vendorHash = "sha256-SrQahSHO5ZIkcLR3BR5CR5BTStW1pH1Ij1Eql0b3tuU=";
+  vendorHash = "sha256-YbpBZhXTlSEKkCRDzFeDWRT8HEsCG2905WVGjxvW6oY=";
 
   ldflags = [
     "-s"
@@ -45,7 +46,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "A content security policy violation collector written in Golang";
     homepage = "https://github.com/jacobbednarz/go-csp-collector";
-    changelog = "https://github.com/jacobbednarz/go-csp-collector/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/jacobbednarz/go-csp-collector/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "go-csp-collector";
     maintainers = with lib.maintainers; [ stepbrobd ];
