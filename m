From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] haskellPackages.lion: patch for base 4.21 and clash-prelude 1.10
Date: Sun, 06 Dec 2026 17:00:20 +0000
Message-ID: <598371.patch.0fcd656112de@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/0fcd656112de9aa13c517804dea2f5a50005159e
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cd3b2dc1db36..de86a813ee62 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -333,6 +333,13 @@ with haskellLib;
   # https://codeberg.org/fgaz/changelog-d/pulls/27
   changelog-d = doJailbreak super.changelog-d;
 
+  # 2026-12-07: Allow base 4.21 and clash-prelude 1.10
+  # https://github.com/standardsemiconductor/lion/pull/26
+  lion = appendPatch (fetchpatch {
+    url = "https://github.com/standardsemiconductor/lion/commit/2bc87c69f4706a45e8b6af8542f88b90d8c27473.patch";
+    hash = "sha256-cf5BTgDcTa8Jr+M8OvwgMvajCfAorZtNlFtH6wCQmMU=";
+  }) super.lion;
+
   # 2026-12-01: Allow Cabal-syntax 3.14, bundled with GHC 9.12
   # https://github.com/phadej/spdx/issues/64
   spdx = doJailbreak super.spdx;
