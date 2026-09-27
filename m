From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pkgconf-lite: use in darwin stdenv
Date: Sun, 27 Sep 2026 00:28:51 +0000
Message-ID: <567296.patch.d039575148f0@nixpkgs.nixlore.dev>
In-Reply-To: <567296@nixpkgs.nixlore.dev>
References: <567296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567296/commits/d039575148f0564754b6666e7d2c376737cffac3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgconf 3.0 deprecates the autotools-based build system in favor of
meson. this is all well and good, except for the fact that pkgconf is
used at a very low part of the darwin stdenv. they provide two paths out
of this: using muon as an alternative to meson, and using pkgconf-lite,
which provides reduced functionality but is built using only standard
make.

in the interest of reducing the number of packages utilized within
stdenv, and given that we do not require functionality beyond that of
standard pkg-config in the darwin stdenv, we opt for the latter
approach. accordingly, this uses pkgconf-lite in place of libpkgconf
within the darwin stdenv. this breaks the cycle when using meson to
build pkgconf.
---
 pkgs/stdenv/darwin/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 83bf9cf58815..3c9305f0fc9f 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -574,12 +574,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # Trying to add libresolv as a dependency causes an infinite recursion. Use pkgconf instead.
         pkg-config =
           (super.pkg-config.override {
-            pkg-config = self.libpkgconf.override {
-              removeReferencesTo = self.removeReferencesTo.override {
-                # Avoid an infinite recursion by using the previous stage‘s sigtool.
-                signingUtils = prevStage.darwin.signingUtils.override { inherit (prevStage.darwin) sigtool; };
-              };
-            };
+            pkg-config = self.pkgconf-lite;
             baseBinName = "pkgconf";
           }).overrideAttrs
             # Passthru the wrapped pkgconf’s stdenv to make the bootstrap assertions happy.
