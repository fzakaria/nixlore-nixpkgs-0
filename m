From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rustPlatform.fetchCargoVendor: make the git used configurable
Date: Thu, 24 Sep 2026 13:45:49 +0000
Message-ID: <566516.patch.59f08b8c3e89@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516/commits/59f08b8c3e893f8a14bd773f221e14e236959fab
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an argument to allow changing the git package used by
fetchCargoVendor.  This will permit using a different version of git
earlier in the bootstrap process, when Nixpkgs' regular git packages
aren't yet available.

Assisted-by: GitHub Copilot CLI 1.0.82 / Claude Opus 5
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/development/compilers/rust/make-rust-platform.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index 254ae918bbf6..cfda981f0357 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -14,6 +14,7 @@
   rustc,
   cargo,
   cargo-auditable ? prev.cargo-auditable,
+  gitMinimal ? prev.buildPackages.gitMinimal,
   stdenv ? prev.stdenv,
   ...
 }:
@@ -27,7 +28,7 @@
     in
     {
       fetchCargoVendor = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-vendor.nix {
-        inherit cargo;
+        inherit cargo gitMinimal;
       };
 
       buildRustPackage = callPackage ../../../build-support/rust/build-rust-package {
