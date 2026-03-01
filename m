From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/94] cpptrace: fix Darwin tests
Date: Sun, 01 Mar 2026 11:33:16 +0000
Message-ID: <495495.patch.0002d7ef1868@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/0002d7ef1868459f43d72e6a6197f529cf0a52fc
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run dsymutil on unittest in preCheck on Darwin so libdwarf can resolve line info during ctest.
Without the generated dSYM, the unittest run fails with DW_DLE_MACHO_CORRUPT_COMMAND(487) in checkPhase.
---
 pkgs/by-name/cp/cpptrace/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cp/cpptrace/package.nix b/pkgs/by-name/cp/cpptrace/package.nix
index 2fc49cba0f0f..bd4dd944f3b1 100644
--- a/pkgs/by-name/cp/cpptrace/package.nix
+++ b/pkgs/by-name/cp/cpptrace/package.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ gtest ];
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    dsymutil unittest
+  '';
+
   doCheck = true;
 
   passthru = {
