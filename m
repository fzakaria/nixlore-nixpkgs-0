From: "Taylor Fausak" <taylor@fausak.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cabal-gild: add top-level attribute
Date: Mon, 26 Oct 2026 14:56:23 +0000
Message-ID: <579257.patch.41622452ccff@nixpkgs.nixlore.dev>
In-Reply-To: <579257@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257/commits/41622452ccffd89f3f44a565f36bad526032e147
X-GitHub-Login: tfausak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b8d3cc3c9dd..56d6d60e62c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3549,6 +3549,11 @@ with pkgs;
 
   hscolour = haskell.lib.compose.justStaticExecutables haskellPackages.hscolour;
 
+  cabal-gild = (haskell.lib.compose.justStaticExecutables haskellPackages.cabal-gild).overrideAttrs {
+    strictDeps = true;
+    __structuredAttrs = true;
+  };
+
   cabal-install = haskell.lib.compose.justStaticExecutables haskellPackages.cabal-install;
 
   stack =
