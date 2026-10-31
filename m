From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-dist: use system aws-lc
Date: Sat, 31 Oct 2026 16:55:45 +0000
Message-ID: <581471.patch.c640f5d5fec4@nixpkgs.nixlore.dev>
In-Reply-To: <581471@nixpkgs.nixlore.dev>
References: <581471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581471/commits/c640f5d5fec4a7c5cd5e61f00e3517d5fba81358
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, incl. aws-lc. this fixes
the build on current staging-next.

ref: https://github.com/axodotdev/cargo-dist/blob/5b14fb0a65229ed7f5d081b024ed8e64f5f42893/Cargo.lock#L147
---
 pkgs/by-name/ca/cargo-dist/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-dist/package.nix b/pkgs/by-name/ca/cargo-dist/package.nix
index b5b6934b446c..4b212a0b4645 100644
--- a/pkgs/by-name/ca/cargo-dist/package.nix
+++ b/pkgs/by-name/ca/cargo-dist/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   pkg-config,
+  aws-lc,
   bzip2,
   xz,
   zstd,
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     bzip2
     xz
     zstd
