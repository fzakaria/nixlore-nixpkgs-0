From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] atf: 0.23 -> 0.26.1
Date: Sat, 28 Nov 2026 04:13:33 +0000
Message-ID: <594449.patch.23b62dbe65ba@nixpkgs.nixlore.dev>
In-Reply-To: <594449@nixpkgs.nixlore.dev>
References: <594449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594449/commits/23b62dbe65ba1f8f116151cd488474039b439ade
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freebsd/atf/releases/tag/atf-0.24
https://github.com/freebsd/atf/releases/tag/atf-0.25
https://github.com/freebsd/atf/releases/tag/atf-0.26
https://github.com/freebsd/atf/releases/tag/atf-0.26.1
---
 pkgs/by-name/at/atf/package.nix | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
index 4a9a0e178292..961943a731b9 100644
--- a/pkgs/by-name/at/atf/package.nix
+++ b/pkgs/by-name/at/atf/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   darwin,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   kyua,
   gitUpdater,
@@ -15,13 +14,13 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "atf";
-  version = "0.23";
+  version = "0.26.1";
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "atf";
     tag = "atf-${finalAttrs.version}";
-    hash = "sha256-g9cXeiCaiyGQXtg6eyrbRQpqk4VLGSFuhfPB+ynbDIo=";
+    hash = "sha256-YdxmkrJIQpOd48RSgQwPgLD76KzKFONc5vlqOaNKIcU=";
   };
 
   postPatch =
@@ -59,27 +58,19 @@ stdenv'.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  makeFlags = [
-    # ATF isn’t compatible with C++17, which is the default on current clang and GCC.
-    "CXXFLAGS=-std=c++14"
-  ];
-
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [
     kyua
   ];
 
-  # Don’t install the test programs for ATF itself; they’re useless
-  # other than as part of the `installCheckPhase`, and they contain
-  # non‐reproducible references to the build directory.
-  postInstall = ''
-    rm -r $out/tests
-  '';
-
+  # ATF expects to run the installed tests. Run them as part of check phase then delete them to avoid creating
+  # references to the ATF build products.
   installCheckPhase = ''
     runHook preInstallCheck
+    cd $out/tests/atf
     HOME=$TMPDIR PATH=$out/bin:$PATH kyua test
+    rm -rf $out/tests
     runHook postInstallCheck
   '';
 
