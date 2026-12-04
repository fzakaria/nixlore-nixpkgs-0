From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] perl: build with zlib in early bootstrap
Date: Fri, 04 Dec 2026 17:51:27 +0000
Message-ID: <597588.patch.62f52ec95721@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588/commits/62f52ec9572119f34676525f55e59eaf7c08b4ed
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/interpreter.nix | 7 +++++--
 pkgs/stdenv/darwin/default.nix                     | 2 ++
 pkgs/stdenv/linux/default.nix                      | 1 +
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 2be556cb801f..7e3d3922d26c 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -21,6 +21,7 @@
   makeWrapper,
   enableCrypt ? true,
   libxcrypt ? null,
+  enableZlib ? true,
   overrides ? config.perlPackageOverrides or (p: { }), # TODO: (self: super: {}) like in python
 }@inputs:
 
@@ -220,7 +221,8 @@ stdenv.mkDerivation (
         # https://github.com/Perl/perl5/issues/22295
         # configure cannot figure out that we have crypt automatically, but we really do
         "-Dd_crypt"
-      ];
+      ]
+      ++ lib.optionals (!enableZlib) [ "-Dnoextensions=Compress/Raw/Zlib" ];
 
     configureScript = lib.optionalString (!crossCompiling) "${stdenv.shell} ./Configure";
 
@@ -258,7 +260,8 @@ stdenv.mkDerivation (
       cf_by="nixpkgs"
       cf_time="$(date -d "@$SOURCE_DATE_EPOCH")"
       EOF
-
+    ''
+    + lib.optionalString enableZlib ''
       # Compress::Raw::Zlib should use our zlib package instead of the one
       # included with the distribution
       cat > ./cpan/Compress-Raw-Zlib/config.in <<EOF
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 5b27be4f2494..0ebc44219dd3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -576,6 +576,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           re2c = null; # Not needed to build Ninja.
         };
 
+        perl = super.perl.override { enableZlib = false; };
+
         # pkg-config builds glib, which checks for `arpa/nameser.h` and fails to build if it can’t find it.
         # libresolv is normally propagated by the SDK, but propagation is disabled early in the bootstrap.
         # Trying to add libresolv as a dependency causes an infinite recursion. Use pkgconf instead.
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index f0d8ff0ea613..adfabf02a63b 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -297,6 +297,7 @@ in
         perl = super.perl.override {
           enableThreading = false;
           enableCrypt = false;
+          enableZlib = false;
         };
 
         # Let gettext "checking for working iconv" success without trying
