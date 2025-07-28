From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] haskellPackages.algebraic-graphs: allow inspection-testing >= 0.6
Date: Mon, 28 Jul 2025 23:02:20 +0000
Message-ID: <429212.patch.182ff5c2a2ce@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/182ff5c2a2cec65aa2d8ccdcc82c9d77276cd789
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ea57d0e936ea..b7de81fd8a44 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -624,6 +624,23 @@ with haskellLib;
   # https://github.com/awakesecurity/nix-graph/issues/5
   nix-graph = doJailbreak super.nix-graph;
 
+  # Allow inspection-testing >= 0.6 in test suite
+  algebraic-graphs =
+    appendPatch
+      (pkgs.fetchpatch2 {
+        name = "algebraic-graphs-0.7-allow-inspection-testing-0.6.patch";
+        url = "https://github.com/snowleopard/alga/commit/d4e43fb42db05413459fb2df493361d5a666588a.patch";
+        hash = "sha256-feGEuALVJ0Zl8zJPIfgEFry9eH/MxA0Aw7zlDq0PC/s=";
+      })
+      (
+        overrideCabal (drv: {
+          prePatch = ''
+            ${drv.prePatch or ""}
+            ${lib.getExe' pkgs.buildPackages.dos2unix "dos2unix"} *.cabal
+          '';
+        }) super.algebraic-graphs
+      );
+
   # Too strict bounds on hspec
   # https://github.com/illia-shkroba/pfile/issues/2
   pfile = doJailbreak super.pfile;
