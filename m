From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] certstrap: 1.4.0 -> 1.4.1
Date: Sun, 08 Nov 2026 08:56:42 +0000
Message-ID: <584870.patch.ff84b6ac4bed@nixpkgs.nixlore.dev>
In-Reply-To: <584870@nixpkgs.nixlore.dev>
References: <584870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584870/commits/ff84b6ac4bed2c6c1226a0cfa2f32eeceadca343
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ce/certstrap/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/certstrap/package.nix b/pkgs/by-name/ce/certstrap/package.nix
index 8e7442b265c0..1c40ecd2c751 100644
--- a/pkgs/by-name/ce/certstrap/package.nix
+++ b/pkgs/by-name/ce/certstrap/package.nix
@@ -2,25 +2,29 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "certstrap";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "square";
     repo = "certstrap";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/KdlGm3rpvvJpQcwR2GiJkkdd0Pb7BP8VyKPtIRjh7M=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-5w79prxZrmB7KazOagmdJH9e5GM7iybQy8ttWxVNTMU=";
   };
 
-  vendorHash = "sha256-Xdq+Lp7IpwrbaPwlni1KT2KDKb9nsHIYSWJ/nDyqm94=";
+  vendorHash = "sha256-wIEr8du0aQvcvQ4VXL6VdhtNUMo/bWVH32gaRQktSA0=";
 
   subPackages = [ "." ];
 
   ldflags = [ "-X main.release=${finalAttrs.version}" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Tools to bootstrap CAs, certificate requests, and signed certificates";
     mainProgram = "certstrap";
