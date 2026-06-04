From: "Daniel Poelzleithner" <git@poelzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: use source-bootstrap chain on x86_64-linux
Date: Thu, 04 Jun 2026 19:03:38 +0000
Message-ID: <528074.patch.71f9844a5a5e@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074/commits/71f9844a5a5e43e84f8b306c31efe7b1d327c4eb
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d41822d60a43..0aa85d3b950c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4349,14 +4349,19 @@ with pkgs;
   wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
 
   rust_1_96 = callPackage ../development/compilers/rust/1_96.nix { };
-  rust = rust_1_96;
+  # On x86_64-linux the default `rust` is the fully source-bootstrapped chain
+  # below (`rustcBootstrapChain.final`). mrustc only bootstraps x86_64-linux, so
+  # every other platform keeps the binary-bootstrapped `rust_1_96`.
+  rust =
+    if stdenv.hostPlatform.system == "x86_64-linux" then rustcBootstrapChain.final else rust_1_96;
 
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-minicargo = callPackage ../development/compilers/mrustc/minicargo.nix { };
   mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix { };
 
   # Full-source Rust bootstrap chain: mrustc -> rustc 1.90.0 -> ... -> 1.96.0.
-  # Opt-in; the default `rustc`/`rustPackages` above remain binary-bootstrapped.
+  # On x86_64-linux this is the default `rust`/`rustPackages` (wired above and
+  # below); `rust_1_96` stays available as the binary-bootstrapped variant.
   rustcBootstrapChain = callPackage ../development/compilers/rust/make-rustc-chain.nix {
     mrustcStage0 = {
       rustc = mrustc-bootstrap;
@@ -4364,7 +4369,7 @@ with pkgs;
     };
   };
   rustPackages_1_96 = rust_1_96.packages.stable;
-  rustPackages = rustPackages_1_96;
+  rustPackages = rust.packages.stable;
 
   inherit (rustPackages)
     cargo
