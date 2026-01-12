From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tests.stdenv: fix preserves-binary-data test
Date: Mon, 12 Jan 2026 12:18:45 +0000
Message-ID: <479322.patch.44c0cd2165dc@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322/commits/44c0cd2165dc8aeac99496e2d7797a1033a32468
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/stdenv/patch-shebangs.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/test/stdenv/patch-shebangs.nix b/pkgs/test/stdenv/patch-shebangs.nix
index 33d84dab9875..86dcdec451fb 100644
--- a/pkgs/test/stdenv/patch-shebangs.nix
+++ b/pkgs/test/stdenv/patch-shebangs.nix
@@ -13,6 +13,9 @@ let
   earlyBash =
     stdenv.__bootPackages.stdenv.__bootPackages.bashNonInteractive or pkgs.bashNonInteractive;
   earlyCoreutils = stdenv.__bootPackages.stdenv.__bootPackages.coreutils or pkgs.coreutils;
+  earlyDiffutils = stdenv.__bootPackages.stdenv.__bootPackages.diffutils or pkgs.diffutils;
+  earlyFindutils = stdenv.__bootPackages.stdenv.__bootPackages.findutils or pkgs.findutils;
+  earlySed = stdenv.__bootPackages.stdenv.__bootPackages.gnused or pkgs.gnused;
 
   tests = {
     bad-shebang = stdenv.mkDerivation {
@@ -216,6 +219,9 @@ let
         builder = "${earlyBash}/bin/bash";
         initialPath = [
           earlyCoreutils
+          earlyDiffutils
+          earlyFindutils
+          earlySed
         ];
         strictDeps = false;
         args = [
