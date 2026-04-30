From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] nixVersions.nixComponents_2_34.nix-util-tests: disable failing test
Date: Thu, 30 Apr 2026 11:38:01 +0000
Message-ID: <515038.patch.a21f98fabcd4@nixpkgs.nixlore.dev>
In-Reply-To: <515038@nixpkgs.nixlore.dev>
References: <515038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515038/commits/a21f98fabcd4ca6d672631732327643e2e0d6812
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to consistently fail in GHA
---
 .../nix/modular/src/libutil-tests/package.nix              | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
index 5bd2fd66542e..33880fc37e4f 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
@@ -35,6 +35,10 @@ mkMesonExecutable (finalAttrs: {
   mesonFlags = [
   ];
 
+  excludedTestPatterns = lib.optionals (lib.versions.majorMinor version == "2.34") [
+    "fchmodatTryNoFollow.fallbackWithoutProc"
+  ];
+
   passthru = {
     tests = {
       run =
@@ -49,7 +53,8 @@ mkMesonExecutable (finalAttrs: {
             ''
             + ''
               export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
-              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage} \
+                --gtest_filter=-${lib.concatStringsSep ":" finalAttrs.excludedTestPatterns}
               touch $out
             ''
           );
