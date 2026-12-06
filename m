From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo: drop obsolete comment about system libgit2
Date: Sun, 06 Dec 2026 21:20:28 +0000
Message-ID: <598465.patch.9014feae8f54@nixpkgs.nixlore.dev>
In-Reply-To: <598465@nixpkgs.nixlore.dev>
References: <598465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598465/commits/9014feae8f546c74c00825230ee00f3aec17329b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this hasn't been true for some time, and since
2b9f1c9bb7455612d76382f3191fd1a4a7e6818c, cargo links to our nixpkgs
libgit2 anyway.
---
 pkgs/development/compilers/rust/cargo.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 5155e41c4578..0fcdb265ea1c 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -61,13 +61,8 @@ rustPlatform.buildRustPackage.override
     ];
 
     env = {
-      # cargo uses git-rs which is made for a version of libgit2 from recent master that
-      # is not compatible with the current version in nixpkgs.
-      #LIBGIT2_SYS_USE_PKG_CONFIG = 1;
-
       # fixes: the cargo feature `edition` requires a nightly version of Cargo, but this is the `stable` channel
       RUSTC_BOOTSTRAP = 1;
-
     }
     // lib.optionalAttrs (stdenv.hostPlatform.rust.rustcTargetSpec == "x86_64-unknown-linux-gnu") {
       # Upstream defaults to lld on x86_64-unknown-linux-gnu, we want to use our linker
