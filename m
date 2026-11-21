From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] rustPlatform.fetchCargoVendor: drop charset-normalizer override
Date: Sat, 21 Nov 2026 22:09:18 +0000
Message-ID: <591501.patch.007a1dad0063@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/007a1dad00630c85deaf1f3d10f90693c2f46727
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are now building charset-normalizer with Cython, which simplifies the
dependency chain again.
---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index b37199c022f6..24cdd60d575e 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   runCommand,
   writers,
-  python3,
+  python3Packages,
   cargo,
   gitMinimal,
   nix-prefetch-git,
@@ -11,14 +11,6 @@
 }:
 
 let
-  python3Packages = python3.pkgs // {
-    # Break the requests -> charset-normalizer -> mypy -> ast-serialize ->
-    # fetchCargoVendor bootstrap cycle without overriding the whole Python scope.
-    requests = python3.pkgs.requests.override {
-      charset-normalizer = python3.pkgs.charset-normalizer.override { withMypyc = false; };
-    };
-  };
-
   replaceWorkspaceValues = writers.writePython3Bin "replace-workspace-values" {
     libraries = with python3Packages; [
       tomli
