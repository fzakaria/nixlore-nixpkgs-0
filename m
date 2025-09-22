From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] haskellPackages.hexstring: restore Unix->DOS conversion of src file
Date: Mon, 22 Sep 2025 12:33:35 +0000
Message-ID: <445213.patch.efcc55998fb9@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/efcc55998fb90b43e20a5411f17d27342f6941db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was removed in #443159 by mistake.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9dce36564107..e70f59986c01 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2640,6 +2640,11 @@ with haskellLib;
   # hexstring is not compatible with newer versions of base16-bytestring
   # See https://github.com/solatis/haskell-hexstring/issues/3
   hexstring = overrideCabal (old: {
+    # GitHub doesn't generate a patch with DOS line endings, so we
+    # need to convert the patched file to Unix line endings
+    prePatch = old.prePatch or "" + ''
+      sed -i -e 's/\r$//' src/Data/HexString.hs
+    '';
     patches = old.patches or [ ] ++ [
       (pkgs.fetchpatch {
         name = "fix-base16-bytestring-compat";
