From: "Sped0n" <hi@sped0n.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] diun: fix build by using Go 1.26
Date: Wed, 11 Nov 2026 03:56:36 +0000
Message-ID: <586543.patch.a5bf9987b5f5@nixpkgs.nixlore.dev>
In-Reply-To: <586543@nixpkgs.nixlore.dev>
References: <586543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586543/commits/a5bf9987b5f56ccece490c78c776e13256c68619
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sped0n <hi@sped0n.com>
---
 pkgs/by-name/di/diun/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diun/package.nix b/pkgs/by-name/di/diun/package.nix
index d9e2dea34064..8c00f16c5012 100644
--- a/pkgs/by-name/di/diun/package.nix
+++ b/pkgs/by-name/di/diun/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
 }:
-buildGoModule (finalAttrs: {
+# https://github.com/crazy-max/diun/blob/9ea9ffdfe144834c7ac88d9873cfcfc06970b0df/Dockerfile#L3
+buildGo126Module (finalAttrs: {
   pname = "diun";
   version = "4.33.1";
 
