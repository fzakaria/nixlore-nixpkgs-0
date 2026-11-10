From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttl: fix build with system aws-lc
Date: Tue, 10 Nov 2026 14:59:06 +0000
Message-ID: <586167.patch.182057d0c7c1@nixpkgs.nixlore.dev>
In-Reply-To: <586167@nixpkgs.nixlore.dev>
References: <586167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586167/commits/182057d0c7c1f51478f77287641db0aa1a22574f
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
index 8f5fd689bf7e..8831f0bedec2 100644
--- a/pkgs/by-name/tt/ttl/package.nix
+++ b/pkgs/by-name/tt/ttl/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
+  aws-lc,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
   versionCheckHook,
   nix-update-script,
 }:
@@ -22,9 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    pkg-config
     versionCheckHook
   ];
 
+  buildInputs = [ aws-lc ];
+
   doInstallCheck = true;
 
   # opt ouf of default features to deselect the update-check feature
