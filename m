From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.liquidhaskell-boot: fix parser tests with megaparsec 9.8
Date: Sun, 29 Nov 2026 20:13:18 +0000
Message-ID: <595203.patch.61cf505cd3fb@nixpkgs.nixlore.dev>
In-Reply-To: <595203@nixpkgs.nixlore.dev>
References: <595203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595203/commits/61cf505cd3fb5483887e3e3398ebfd81fa030123
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix  | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3dbefad962a5..2300fb23c2d6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3274,6 +3274,25 @@ with haskellLib;
   # including the current one in nixpkgs.
   liquid-fixpoint = dontCheck super.liquid-fixpoint;
 
+  # Parser test expectations for megaparsec >= 9.8.2; the second patch undoes
+  # the first one's change to the "Missing |" test
+  liquidhaskell-boot = appendPatches [
+    (fetchpatch {
+      name = "liquidhaskell-boot-megaparsec-9.8-tests.patch";
+      url = "https://github.com/ucsd-progsys/liquidhaskell/commit/f94a5a8e314409c45ca8cef8b727728b2c548047.patch";
+      relative = "liquidhaskell-boot";
+      includes = [ "tests/Parser.hs" ];
+      hash = "sha256-zz+dzDbtyni7g9ge6xho8GWIGqDxsZMm/XTopvq0zPs=";
+    })
+    (fetchpatch {
+      name = "liquidhaskell-boot-megaparsec-9.8.2-tests.patch";
+      url = "https://github.com/ucsd-progsys/liquidhaskell/commit/8f0200db38dc296850b9d146b1b634645c150317.patch";
+      relative = "liquidhaskell-boot";
+      includes = [ "tests/Parser.hs" ];
+      hash = "sha256-O2kRrm2/NQlhKEGcbMy/Xkd6hSsOKtlVD5EtdFDmPks=";
+    })
+  ] super.liquidhaskell-boot;
+
   # 2025-8-26: Too strict bounds on containers and text, see: https://github.com/stackbuilders/inflections-hs/pull/83
   inflections = doJailbreak super.inflections;
 
