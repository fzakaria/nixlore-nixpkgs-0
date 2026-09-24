From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cargo-auditable: bootstrap gitMinimal
Date: Thu, 24 Sep 2026 13:45:50 +0000
Message-ID: <566516.patch.e712aca39efe@nixpkgs.nixlore.dev>
In-Reply-To: <566516@nixpkgs.nixlore.dev>
References: <566516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566516/commits/e712aca39efe9e966b4897f8f22a4cfe83b088fc
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git is expecting to add Rust as a dependency in near future.  Currently,
fetchCargoVendor uses nix-prefetch-git, which means building rustc/cargo
from source requires Git.  As such, it's impossible to make Git depend
on Rust without introducing infinite recursion.

Add an extra Git build, built against the prebuilt binary Rust
toolchain, and use that as part of the Rust bootstrap process, in
particular for cargo-auditable.  Like the prebuilt Rust binaries, this
isn't exposed to Nixpkgs users, and only exists so that the exposed Rust
platform packages can be built.

Assisted-by: GitHub Copilot CLI 1.0.82 / Claude Opus 5
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/by-name/ca/cargo-auditable/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-auditable/package.nix b/pkgs/by-name/ca/cargo-auditable/package.nix
index 064df430d374..da191e8b6358 100644
--- a/pkgs/by-name/ca/cargo-auditable/package.nix
+++ b/pkgs/by-name/ca/cargo-auditable/package.nix
@@ -3,15 +3,26 @@
   callPackage,
   makeRustPlatform,
   nix-update-script,
+  rust,
+  gitMinimal,
 }:
 let
   # Need to use the build platform rustc and Cargo so that
-  # we don't infrec
+  # we don't infrec, as well as Git compiled using the prebuilt packages to
+  # avoid the circular dependency of Git needing Rust needing cargo-auditable
+  # needing Git.
   rustPlatform = makeRustPlatform {
     inherit (buildPackages) rustc;
     cargo = buildPackages.cargo.override {
       auditable = false;
     };
+    gitMinimal = gitMinimal.override {
+      inherit (rust.packages.prebuilt) cargo rustc;
+
+      # Tests are slow and, since this package won't be exposed to Nixpkgs
+      # users, won't be worthwhile.
+      doInstallCheck = false;
+    };
   };
 
   auditableBuilder = callPackage ./builder.nix {
