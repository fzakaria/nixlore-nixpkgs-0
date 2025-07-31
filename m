From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] haskellPackages.algebraic-graphs: allow inspection-testing >= 0.6
Date: Thu, 31 Jul 2025 10:47:59 +0000
Message-ID: <429810.patch.e48f0698e7be@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/e48f0698e7be58648c04a4f0fb2ad53044b8a112
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c901bbd655e0..9c48012ad953 100644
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
