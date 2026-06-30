From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] cargo: fix build with forced system packages
Date: Tue, 30 Jun 2026 15:52:19 +0000
Message-ID: <537108.patch.2b9f1c9bb745@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108/commits/2b9f1c9bb7455612d76382f3191fd1a4a7e6818c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 64aa7d9cffd2..5155e41c4578 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -10,6 +10,8 @@
   openssl,
   cmake,
   zlib,
+  libgit2,
+  sqlite,
   installShellFiles,
   makeWrapper,
   rustPlatform,
@@ -54,6 +56,8 @@ rustPlatform.buildRustPackage.override
       python3
       openssl
       zlib
+      libgit2
+      sqlite
     ];
 
     env = {
