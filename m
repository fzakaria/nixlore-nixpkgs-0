From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] haskellPackages.quickcheck-string-random: patch for QuickCheck 2.17
Date: Sun, 06 Dec 2026 17:00:11 +0000
Message-ID: <598371.patch.a000edc77b8a@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/a000edc77b8a23196aace69140be42a1e3112b34
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 384cc2e9246f..6cebca4d40b4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -491,6 +491,14 @@ with haskellLib;
   # https://github.com/int-e/QuickCheck-safe/issues/3
   QuickCheck-safe = doJailbreak super.QuickCheck-safe;
 
+  # 2026-12-06: Allow QuickCheck 2.16 and 2.17
+  # https://github.com/hiratara/hs-string-random/pull/30
+  quickcheck-string-random = appendPatch (fetchpatch {
+    url = "https://github.com/hiratara/hs-string-random/commit/31445074ed113abc3d05759712c31f124a6c918a.patch";
+    relative = "quickcheck";
+    hash = "sha256-E6vgfcUU+cJp38H0GBFaeF7+MWz/AQw4hhrnrNhrfKw=";
+  }) super.quickcheck-string-random;
+
   # Work around -Werror failures until a more permanent solution is released
   # https://github.com/haskell-cryptography/HsOpenSSL/issues/88
   # https://github.com/haskell-cryptography/HsOpenSSL/issues/93
