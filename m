From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitMinimal: fix cross compiling
Date: Wed, 04 Nov 2026 19:08:09 +0000
Message-ID: <583291.patch.dce3eae6bdac@nixpkgs.nixlore.dev>
In-Reply-To: <583291@nixpkgs.nixlore.dev>
References: <583291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583291/commits/dce3eae6bdac31278bc0c6777576268592d50c56
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overridden cargo cannot be spliced to the correct target just by being put in nativeBuildInputs
---
 pkgs/by-name/gi/gitMinimal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
index 52143117c967..55afa8ecde3d 100644
--- a/pkgs/by-name/gi/gitMinimal/package.nix
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -1,7 +1,7 @@
 {
   git,
   stdenv,
-  cargo,
+  buildPackages,
   curl,
   curlMinimal,
   ...
@@ -14,7 +14,7 @@ git.override (
     perlSupport = false;
     rustSupport = false; # Needed for bootstrap
     withpcre2 = false;
-    cargo = cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
+    cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
     curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
   }
   // removeAttrs args [
