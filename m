From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.fix-whitespace: enable separate bin output
Date: Fri, 29 Aug 2025 11:23:32 +0000
Message-ID: <438224.patch.99f28dc6b6ea@nixpkgs.nixlore.dev>
In-Reply-To: <438224@nixpkgs.nixlore.dev>
References: <438224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438224/commits/99f28dc6b6ea1be5e5534feeb2d54cbf890b5d44
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package exposes a library, but most use cases probably just involve running
the included executable.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 985e291c0cf6..e8bc8f714f58 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -123,6 +123,9 @@ builtins.intersectAttrs super {
     + drv.preCheck or "";
   }) super.agda2lagda;
 
+  # Executable is of interest without the closure of the library
+  fix-whitespace = enableSeparateBinOutput super.fix-whitespace;
+
   # scrypt requires SSE2
   password = super.password.override (
     lib.optionalAttrs (!(lib.meta.availableOn pkgs.stdenv.hostPlatform self.scrypt)) {
