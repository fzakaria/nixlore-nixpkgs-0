From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgit-pink: fix build with GCC 15
Date: Wed, 21 Jan 2026 16:07:18 +0000
Message-ID: <482335.patch.e4fd38e2a29f@nixpkgs.nixlore.dev>
In-Reply-To: <482335@nixpkgs.nixlore.dev>
References: <482335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482335/commits/e4fd38e2a29f9a0e567640d74fe7f965a4daa20b
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/cgit/common.nix | 2 ++
 pkgs/applications/version-management/cgit/pink.nix   | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/cgit/common.nix b/pkgs/applications/version-management/cgit/common.nix
index ccd202fa3fe3..c3b90eb6782f 100644
--- a/pkgs/applications/version-management/cgit/common.nix
+++ b/pkgs/applications/version-management/cgit/common.nix
@@ -8,6 +8,7 @@
   description,
   maintainers,
   passthru ? { },
+  env ? { },
 }:
 
 {
@@ -39,6 +40,7 @@ stdenv.mkDerivation {
     src
     gitSrc
     passthru
+    env
     ;
 
   separateDebugInfo = true;
diff --git a/pkgs/applications/version-management/cgit/pink.nix b/pkgs/applications/version-management/cgit/pink.nix
index 3ff143326027..e9b306aaad90 100644
--- a/pkgs/applications/version-management/cgit/pink.nix
+++ b/pkgs/applications/version-management/cgit/pink.nix
@@ -21,6 +21,10 @@ callPackage (import ./common.nix rec {
     sha256 = "0w43a35mhc2qf2gjkxjlnkf2lq8g0snf34iy5gqx2678yq7llpa0";
   };
 
+  # C23 (which is the default since GCC 15) introduced the `unreachable` macro,
+  # which conflicts with a function called `unreachable` in the `gitSrc` tree.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   homepage = "https://git.causal.agency/cgit-pink/about/";
   description = "cgit fork aiming for better maintenance";
   maintainers = with lib.maintainers; [ sternenseemann ];
