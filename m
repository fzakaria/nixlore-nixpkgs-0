From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkp224o: add optional regex support and batch size parameters
Date: Wed, 26 Nov 2025 15:40:34 +0000
Message-ID: <465288.patch.cf2e36541c3d@nixpkgs.nixlore.dev>
In-Reply-To: <465288@nixpkgs.nixlore.dev>
References: <465288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465288/commits/cf2e36541c3d03b62ddd276b503804dfa894b1d5
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkp224o/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkp224o/package.nix b/pkgs/by-name/mk/mkp224o/package.nix
index b28e7ec71b1f..9d347181265f 100644
--- a/pkgs/by-name/mk/mkp224o/package.nix
+++ b/pkgs/by-name/mk/mkp224o/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   autoreconfHook,
   libsodium,
+  pcre2,
+  regexSupport ? false,
+  batchSize ? 2048,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,10 +56,14 @@ stdenv.mkDerivation rec {
       ''
         install -D ${
           stdenv.mkDerivation {
-            name = "mkp224o-${suffix}-${version}";
-            inherit version src configureFlags;
+            pname = "mkp224o-${suffix}";
+            inherit version src;
+            configureFlags =
+              configureFlags
+              ++ [ "--enable-batchnum=${builtins.toString batchSize}" ]
+              ++ lib.optionals regexSupport [ "--enable-regex=yes" ];
             nativeBuildInputs = [ autoreconfHook ];
-            buildInputs = [ libsodium ];
+            buildInputs = [ libsodium ] ++ lib.optionals regexSupport [ pcre2 ];
             installPhase = "install -D mkp224o $out";
           }
         } $out/bin/mkp224o-${suffix}
