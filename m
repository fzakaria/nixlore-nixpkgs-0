From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rt: fix 'Wide character in subroutine entry' crash on every request
Date: Mon, 04 May 2026 08:18:14 +0000
Message-ID: <516372.patch.80178a907306@nixpkgs.nixlore.dev>
In-Reply-To: <516372@nixpkgs.nixlore.dev>
References: <516372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516372/commits/80178a9073062a303d4bfd019d34cf50ebcfcecb
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/rt/rt/package.nix b/pkgs/by-name/rt/rt/package.nix
index 71e4ab7b5841..cfeca25b7aa6 100644
--- a/pkgs/by-name/rt/rt/package.nix
+++ b/pkgs/by-name/rt/rt/package.nix
@@ -4,6 +4,7 @@
   autoreconfHook,
   buildEnv,
   fetchFromGitHub,
+  fetchpatch,
   perl,
   perlPackages,
   makeWrapper,
@@ -25,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./dont-check-users_groups.patch # needed for "make testdeps" to work in the build
     ./override-generated.patch
+    # Fix "Wide character in subroutine entry" crash on every request
+    # merged upstream
+    (fetchpatch {
+      url = "https://github.com/bestpractical/rt/commit/f8f03dd6e69dfbf4eb71e3ded0f793af4721a06d.patch";
+      hash = "sha256-Mk8ve8n5tgyyHT7RAt2o+QnUlcYNOu95lNjku6VgXS0=";
+    })
   ];
 
   nativeBuildInputs = [
