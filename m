From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] julia_110: skip loading tests that need network
Date: Thu, 22 Oct 2026 11:21:26 +0000
Message-ID: <577289.patch.a1e84bf50959@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/a1e84bf50959e8a7d5464f58a70172c77c4dd5b9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension tests in loading.jl run Pkg.precompile() in a child
process, which tries to reach pkg.julialang.org and fails in the
sandbox. julia 1.11+ already skip "loading"; do the same for 1.10.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/compilers/julia/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index af09a91b3210..604db0c4ee3b 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -40,8 +40,11 @@ let
     "ambiguous"
     "compiler/contextual"
   ]
-  ++ lib.optionals (lib.versionAtLeast version "1.11") [
+  ++ lib.optionals (lib.versionAtLeast version "1.10") [
+    # Loading tests try to download package registries in the sandbox.
     "loading"
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "1.11") [
     "cmdlineargs"
   ]
   ++ lib.optionals (lib.versionAtLeast version "1.12") [
