From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: fix meta
Date: Mon, 23 Mar 2026 17:52:23 +0000
Message-ID: <502743.patch.6200a034ea98@nixpkgs.nixlore.dev>
In-Reply-To: <502743@nixpkgs.nixlore.dev>
References: <502743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502743/commits/6200a034ea98279a5ef7888876fc0d2d931cea7c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index c72f51a8c50e..7c23504a0a48 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "rolldown";
     repo = "rolldown";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-uqgJN7jn70z3cQlEEyk+0TeiHDn1AkvMmCaEOksHxhM=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -86,7 +87,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "Fast Rust-based bundler for JavaScript (built for openclaw)";
+    changelog = "https://github.com/rolldown/rolldown/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Fast Rust-based bundler for JavaScript";
+    homepage = "https://github.com/rolldown/rolldown";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.chrisportela ];
     inherit (nodejs_22.meta) platforms;
   };
 })
