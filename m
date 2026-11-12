From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scion: fix build by using go 1.26
Date: Thu, 12 Nov 2026 12:39:49 +0000
Message-ID: <587176.patch.63cf05cf6526@nixpkgs.nixlore.dev>
In-Reply-To: <587176@nixpkgs.nixlore.dev>
References: <587176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587176/commits/63cf05cf6526aaac183b67c90482765b8f66c637
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build started failing with
commit 20e75b6b4f8ac2575b9d0da79d993cfff845099c
"go, buildGoModule: default to 1.27"
---
 pkgs/by-name/sc/scion/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index e9d052067ea0..7dd28ad4690b 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
   ciMode ? true, # Override to false to run time-sensitive tests locally
 }:
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "scion";
 
   version = "0.15.1";
