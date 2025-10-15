From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/73] haskellPackages.nix-paths: provide pkgs.nix for libraryToolDepends
Date: Wed, 15 Oct 2025 13:11:51 +0000
Message-ID: <452254.patch.2d2cef06136b@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/2d2cef06136b00fad0048ab87a3992b9d4a109cc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 985ea3165e3d..215812ba99a8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -652,6 +652,16 @@ with haskellLib;
   # https://github.com/awakesecurity/nix-graph/issues/5
   nix-graph = doJailbreak super.nix-graph;
 
+  # Pass in `pkgs.nix` for the required tools. This means that overriding
+  # them sort of works, but only if you override all instances.
+  nix-paths = super.nix-paths.override {
+    nix-build = pkgs.nix;
+    nix-env = pkgs.nix;
+    nix-hash = pkgs.nix;
+    nix-instantiate = pkgs.nix;
+    nix-store = pkgs.nix;
+  };
+
   # Fix `mv` not working on directories
   turtle = appendPatches [
     (pkgs.fetchpatch {
