From: "JD Flamm" <judsonwebdesign@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swift: clean up -mtls-dialect=gnu2 removal in cc-wrapper
Date: Tue, 14 Jul 2026 23:41:50 +0000
Message-ID: <541998.patch.c575bccc361b@nixpkgs.nixlore.dev>
In-Reply-To: <541998@nixpkgs.nixlore.dev>
References: <541998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541998/commits/c575bccc361beec9dc53a6d69e3c96b476436ea4
X-GitHub-Login: Triforcey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous fix using --replace-fail left an empty single-quoted
string ('') in the add-local-cc-cflags-before.sh file when
-mtls-dialect=gnu2 was the only machine flag. While this did not
cause swiftc to fail, it was not clean.

Use --replace-quiet to remove the entire quoted token
'-mtls-dialect=gnu2' (single-flag case) or the space-prefixed
flag ' -mtls-dialect=gnu2' (multi-flag case), leaving no artifacts.
---
 pkgs/development/compilers/swift/compiler/default.nix | 3 ++-
 pkgs/development/compilers/swift/wrapper/default.nix  | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index b72507c88c93..89eb84350e53 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -126,7 +126,8 @@ let
         # support (added in Clang 19.1). The cc-wrapper adds it based
         # on the system Clang version, so strip it here.
         substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
-          --replace-fail "-mtls-dialect=gnu2" ""
+          --replace-quiet "'-mtls-dialect=gnu2'" "" \
+          --replace-quiet " -mtls-dialect=gnu2" ""
       '';
   });
 
diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
index 45b2ce1769f8..3fb25a2525e7 100644
--- a/pkgs/development/compilers/swift/wrapper/default.nix
+++ b/pkgs/development/compilers/swift/wrapper/default.nix
@@ -49,7 +49,8 @@ stdenv.mkDerivation (
           # support (added in Clang 19.1). The cc-wrapper adds it based
           # on the system Clang version, so strip it here.
           substituteInPlace $out/nix-support/add-local-cc-cflags-before.sh \
-            --replace-fail "-mtls-dialect=gnu2" ""
+            --replace-quiet "'-mtls-dialect=gnu2'" "" \
+            --replace-quiet " -mtls-dialect=gnu2" ""
         ''
         # We need the libc++ headers corresponding to the LLVM version of
         # Swift’s Clang.
