From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hydra-queue-runner: fix forced system deps
Date: Tue, 03 Nov 2026 18:23:02 +0000
Message-ID: <582777.patch.d3cacada6648@nixpkgs.nixlore.dev>
In-Reply-To: <582777@nixpkgs.nixlore.dev>
References: <582777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582777/commits/d3cacada6648c88f4d7e73cf4cfbfadda57613c6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydra-queue-runner/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/hy/hydra-queue-runner/package.nix b/pkgs/by-name/hy/hydra-queue-runner/package.nix
index 82a82273c15f..75dd149eb4be 100644
--- a/pkgs/by-name/hy/hydra-queue-runner/package.nix
+++ b/pkgs/by-name/hy/hydra-queue-runner/package.nix
@@ -5,6 +5,10 @@
   pkg-config,
   protobuf,
   rust-jemalloc-sys,
+  aws-lc,
+  sqlite,
+  zstd,
+  xz,
   nixosTests,
   withOtel ? false,
 }:
@@ -30,6 +34,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     protobuf
     rust-jemalloc-sys
+    aws-lc
+    sqlite
+    zstd
+    xz
   ];
 
   # The unit tests spin up a PostgreSQL instance, which is not available in the sandbox.
