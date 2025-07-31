From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc: un-mark broken for LLVM stdenv
Date: Thu, 31 Jul 2025 10:51:11 +0000
Message-ID: <429811.patch.0862829a2263@nixpkgs.nixlore.dev>
In-Reply-To: <429811@nixpkgs.nixlore.dev>
References: <429811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429811/commits/0862829a2263a767465ec15f7ca96b4dea9dd426
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Essentially reverts ebbcb003f9082e54f68d02c5da596811e56a142d since
6814b2f572ca851a9142b2f2f34db0a14838ee49 fixes it.

(cherry picked from commit 9093a19b61f317e812a124fa651cb58fc499245a)
---
 pkgs/development/compilers/rust/rustc.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index c64cca3297d2..49b5fb432720 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -452,10 +452,5 @@ stdenv.mkDerivation (finalAttrs: {
     # If rustc can't target a platform, we also can't build rustc for
     # that platform.
     badPlatforms = rustc.badTargetPlatforms;
-    # Builds, but can't actually compile anything
-    # https://github.com/NixOS/nixpkgs/issues/311930
-    # https://github.com/rust-lang/rust/issues/55120
-    # https://github.com/rust-lang/rust/issues/82521
-    broken = stdenv.hostPlatform.useLLVM;
   };
 })
