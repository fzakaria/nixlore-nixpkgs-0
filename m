From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ispc: remove upstreamed disabling of tests
Date: Thu, 18 Dec 2025 03:42:26 +0000
Message-ID: <471870.patch.7f2f0b9fcbb0@nixpkgs.nixlore.dev>
In-Reply-To: <471870@nixpkgs.nixlore.dev>
References: <471870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471870/commits/7f2f0b9fcbb0ec5430335ad42a6fc87f24bde4b8
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispc/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index c7312abea807..d4e1fa69c181 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -54,14 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       substituteInPlace src/util.cpp \
         --replace-fail "#ifdef _LIBCPP_VERSION" "#if FALSE"
-    ''
-    # These tests fail on x86_64-darwin, see ispc/ispc#{3529, 3623}
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      substituteInPlace tests/func-tests/round-float16-uniform.ispc \
-        --replace-fail "// See issue #3529" "// rule: skip on OS=mac"
-
-      substituteInPlace tests/func-tests/round-float16-varying.ispc \
-        --replace-fail "// See issue #3529" "// rule: skip on OS=mac"
     '';
 
   inherit testedTargets;
