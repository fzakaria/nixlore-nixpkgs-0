From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.finite-typelits: patch for QuickCheck 2.17
Date: Mon, 07 Dec 2026 15:06:31 +0000
Message-ID: <598796.patch.08ba946655eb@nixpkgs.nixlore.dev>
In-Reply-To: <598796@nixpkgs.nixlore.dev>
References: <598796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598796/commits/08ba946655eb7cdf5922743a42b6fa1765bb1b43
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix          | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b4c30311b33d..f9e0a1379d0b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1646,9 +1646,14 @@ with haskellLib;
   # Break infinite recursion via optparse-applicative (alternatively, dontCheck syb)
   prettyprinter-ansi-terminal = dontCheck super.prettyprinter-ansi-terminal;
 
-  # 2026-05-18: allow QuickCheck 2.16
-  # Already updated upstream, but not released on hackage, yet.
-  finite-typelits = warnAfterVersion "0.2.1.0" (doJailbreak super.finite-typelits);
+  # 2026-12-07: allow QuickCheck 2.17, which now provides the tests' Arbitrary Natural instance
+  # https://github.com/mniip/finite-typelits/pull/28
+  finite-typelits = warnAfterVersion "0.2.1.0" (
+    appendPatch (fetchpatch {
+      url = "https://github.com/mniip/finite-typelits/commit/32a3db13378a93266eff1bbe4b8c2a348d715463.patch";
+      hash = "sha256-t0TtwW1e7ch7LoGBn/VkskwNUFETAJgx4JKDXsRViQA=";
+    }) super.finite-typelits
+  );
 
   # 2026-05-17: allow QuickCheck 2.16
   # https://github.com/fizruk/http-api-data/issues/157
