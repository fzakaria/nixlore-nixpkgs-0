From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hydra-evaluator: fix forced system libraries
Date: Tue, 03 Nov 2026 18:22:59 +0000
Message-ID: <582777.patch.ebd96ae5f7e4@nixpkgs.nixlore.dev>
In-Reply-To: <582777@nixpkgs.nixlore.dev>
References: <582777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582777/commits/ebd96ae5f7e4a45aed9609b953975121f94e32bd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-evaluator/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-evaluator/package.nix b/pkgs/by-name/hy/hydra-evaluator/package.nix
index 41a551876d1d..f8063be75bc4 100644
--- a/pkgs/by-name/hy/hydra-evaluator/package.nix
+++ b/pkgs/by-name/hy/hydra-evaluator/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   protobuf,
   rust-jemalloc-sys,
+  aws-lc,
   nixosTests,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     protobuf
     rust-jemalloc-sys
+    aws-lc
   ];
 
   # The unit tests spin up a PostgreSQL instance, which is not available in the
