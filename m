From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] galene: run all tests in passthru
Date: Thu, 05 Nov 2026 04:24:04 +0000
Message-ID: <583458.patch.e44750bf47dc@nixpkgs.nixlore.dev>
In-Reply-To: <583458@nixpkgs.nixlore.dev>
References: <583458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583458/commits/e44750bf47dcbad03e61a42344a702c2b7b59451
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/galene.nix             | 1 +
 pkgs/by-name/ga/galene/package.nix | 3 +--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
index 7d3a3eabd422..4051fb947830 100644
--- a/nixos/tests/galene.nix
+++ b/nixos/tests/galene.nix
@@ -8,6 +8,7 @@ let
   galeneTestGroupAdminPassword = "1234";
 in
 {
+  recurseForDerivations = true;
   basic = runTest (
     { pkgs, lib, ... }:
     {
diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index 6e3bf21bcc0e..b4c569e81446 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -21,7 +21,6 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
   ];
   preCheck = "export TZ=UTC";
 
@@ -36,7 +35,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru = {
-    tests.vm = nixosTests.galene.basic;
+    tests = { inherit (nixosTests) galene; };
     updateScript = nix-update-script {
       extraArgs = [ "--version-regex=galene-(.*)" ];
     };
