From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskellPackages.turtle: fix mv not working on dirs
Date: Mon, 22 Sep 2025 12:33:22 +0000
Message-ID: <445213.patch.9666a0de1b47@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/9666a0de1b471db03519d4d59d14bf9321a3ff89
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes spago.tests, for example.
---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c682bcaab6b2..fc9800377146 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -683,6 +683,16 @@ with haskellLib;
   # https://github.com/awakesecurity/nix-graph/issues/5
   nix-graph = doJailbreak super.nix-graph;
 
+  # Fix `mv` not working on directories
+  turtle = appendPatches [
+    (pkgs.fetchpatch {
+      name = "turtle-fix-mv.patch";
+      url = "https://github.com/Gabriella439/turtle/commit/b3975531f8d6345da54b005f226adab095085865.patch";
+      sha256 = "sha256-EqvMQpRz/7hbY6wJ0xG8Ou6oKhwWdpjzBv+NPW6tnSY=";
+      includes = [ "src/Turtle/Prelude.hs" ];
+    })
+  ] super.turtle;
+
   # Allow inspection-testing >= 0.6 in test suite
   algebraic-graphs = appendPatch (pkgs.fetchpatch2 {
     name = "algebraic-graphs-0.7-allow-inspection-testing-0.6.patch";
