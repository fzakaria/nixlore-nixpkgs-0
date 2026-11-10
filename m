From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5: unconditionalize Compress::Raw::Zlib patching
Date: Tue, 10 Nov 2026 00:20:13 +0000
Message-ID: <585800.patch.eaefc9a4964c@nixpkgs.nixlore.dev>
In-Reply-To: <585800@nixpkgs.nixlore.dev>
References: <585800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585800/commits/eaefc9a4964cc57609c951f3476027047bf117a2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only perl version in nixpkgs is currently 5.42.3, so having a
conditional to check for ≥5.40.0 is not useful. perl538 was removed in
https://github.com/NixOS/nixpkgs/commit/422af29238f801a33bbc6130b6432bbf07235451.
---
 pkgs/development/interpreters/perl/interpreter.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 8f208502d59e..2be556cb801f 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -263,17 +263,11 @@ stdenv.mkDerivation (
       # included with the distribution
       cat > ./cpan/Compress-Raw-Zlib/config.in <<EOF
       BUILD_ZLIB   = False
-      INCLUDE      = ${zlib.dev}/include
-      LIB          = ${zlib.out}/lib
+      ZLIB_INCLUDE = ${zlib.dev}/include
+      ZLIB_LIB     = ${zlib.out}/lib
       OLD_ZLIB     = False
       GZIP_OS_CODE = AUTO_DETECT
       USE_ZLIB_NG  = False
-    ''
-    + lib.optionalString (lib.versionAtLeast version "5.40.0") ''
-      ZLIB_INCLUDE = ${zlib.dev}/include
-      ZLIB_LIB     = ${zlib.out}/lib
-    ''
-    + ''
       EOF
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
