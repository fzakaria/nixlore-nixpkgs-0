From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.104.7 -> 1.106.3
Date: Thu, 03 Dec 2026 17:18:06 +0000
Message-ID: <597119.patch.9c8a8ea4e876@nixpkgs.nixlore.dev>
In-Reply-To: <597119@nixpkgs.nixlore.dev>
References: <597119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597119/commits/9c8a8ea4e8766d527a209c55582541a798469dc2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://tailscale.com/changelog#client
Assisted-by: Pi (OpenAI GPT-6.2 Sol; gpt-6.2-sol)
(cherry picked from commit 39ed3f560f09ea292ebab16e447c5d3b4ff3b8f5)
---
 pkgs/by-name/ta/tailscale/package.nix | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 400c38e404e1..76a52717e81f 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -4,7 +4,6 @@
 
   buildGo127Module,
   fetchFromGitHub,
-  fetchpatch2,
 
   makeWrapper,
   installShellFiles,
@@ -29,7 +28,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tailscale";
-  version = "1.104.7";
+  version = "1.106.3";
 
   outputs = [
     "out"
@@ -40,25 +39,10 @@ buildGo127Module (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6bCZpWZY4IYF5Vz/a65naqAa83IIPvmk2yuqet317n8=";
+    hash = "sha256-xdNOzdp+ZI4y2zL4nYnvccFxq/cchQ+S3AG3Qwyf2/w=";
   };
 
-  patches = [
-    # ssh/tailssh: accept an empty --groups= in the incubator
-    # https://github.com/tailscale/tailscale/pull/22160
-    (fetchpatch2 {
-      url = "https://github.com/tailscale/tailscale/commit/ebbf2d1980466043b3a9a41cbd6d7e50ab2da02b.patch?full_index=1";
-      hash = "sha256-W5gdLkK+Es5boZ83psjGo4ELUWc/Y+uidVLDnNFvYIs=";
-    })
-    # drive/driveimpl/compositedav: don't run ttlcache cleanup goroutines
-    # https://github.com/tailscale/tailscale/pull/21906
-    (fetchpatch2 {
-      url = "https://github.com/tailscale/tailscale/commit/a6cffd0a6d11ef8aa3a0ca0ddc15879d0845605d.patch?full_index=1";
-      hash = "sha256-wzWVZQvH28cbmUxoXq4Qq4xD6eR/YgNbCTrySKQ2UDg=";
-    })
-  ];
-
-  vendorHash = "sha256-IJ0m56UP0RyMBE5eQeQ082EMJZfvrgE37lfPHE2ujCA=";
+  vendorHash = "sha256-OtxkMh/cpH2wN0+yThIRCVgtTwzK7rCqDl0LDgrVEYg=";
 
   nativeBuildInputs = [
     makeWrapper
