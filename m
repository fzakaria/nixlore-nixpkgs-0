From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hydra-ad-hoc: fix forced system libraries
Date: Tue, 03 Nov 2026 18:23:00 +0000
Message-ID: <582777.patch.7fdf790f6fc5@nixpkgs.nixlore.dev>
In-Reply-To: <582777@nixpkgs.nixlore.dev>
References: <582777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582777/commits/7fdf790f6fc53a96f2a2bc839f92ca0b68b812d8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-ad-hoc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
index 9734aadc2b71..d8c951a93242 100644
--- a/pkgs/by-name/hy/hydra-ad-hoc/package.nix
+++ b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
@@ -6,6 +6,7 @@
   postgresql,
   protobuf,
   rust-jemalloc-sys,
+  aws-lc,
   nixosTests,
   withOtel ? false,
 }:
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     protobuf
     rust-jemalloc-sys
+    aws-lc
   ];
 
   # The tests start their own throwaway PostgreSQL instances.
