From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghcHEAD: stop applying upstreamed sphinx 9 patch
Date: Sun, 15 Mar 2026 15:58:04 +0000
Message-ID: <500108.patch.2b2e1c60ebb8@nixpkgs.nixlore.dev>
In-Reply-To: <500108@nixpkgs.nixlore.dev>
References: <500108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500108/commits/2b2e1c60ebb8a6fc6073d48d17c60232b87f9ff9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index d9635b7cfcd2..d5f8092cf374 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -321,7 +321,9 @@
       ]
 
       # Fix docs build with Sphinx >= 9 https://gitlab.haskell.org/ghc/ghc/-/issues/26810
-      ++ [ ./ghc-9.6-or-later-docs-sphinx-9.patch ]
+      ++ lib.optionals (lib.versionOlder version "9.15.20260129") [
+        ./ghc-9.6-or-later-docs-sphinx-9.patch
+      ]
 
       # Fixes rts/Types.h missing from the install when targeting javascript
       # See https://gitlab.haskell.org/ghc/ghc/-/merge_requests/15740, krank:ignore-line
