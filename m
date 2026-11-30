From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opusfile: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:35:58 +0000
Message-ID: <595445.patch.a7f2b1d11f7a@nixpkgs.nixlore.dev>
In-Reply-To: <595445@nixpkgs.nixlore.dev>
References: <595445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595445/commits/a7f2b1d11f7a15e4ba9df96f6bbd81095998e58d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/op/opusfile/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opusfile/package.nix b/pkgs/by-name/op/opusfile/package.nix
index c6f78c1a4ffd..667ce8250f2c 100644
--- a/pkgs/by-name/op/opusfile/package.nix
+++ b/pkgs/by-name/op/opusfile/package.nix
@@ -7,6 +7,7 @@
   libogg,
   libopus,
   fetchpatch,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.12";
   src = fetchurl {
     url = "https://downloads.xiph.org/releases/opus/opusfile-${finalAttrs.version}.tar.gz";
-    sha256 = "02smwc5ah8nb3a67mnkjzqmrzk43j356hgj2a97s9midq40qd38i";
+    hash = "sha256-EY2GAcEt1qRPUkI+aMqQg8yfK/5y2nqMGssiqArjVQs=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       name = "CVE-2022-47021.patch";
       url = "https://github.com/xiph/opusfile/commit/0a4cd796df5b030cb866f3f4a5e41a4b92caddf5.patch";
-      sha256 = "sha256-XThI/ys5caB+OncFVfxm5IsvQPy1MbLQKwIlYjPvTJQ=";
+      hash = "sha256-XThI/ys5caB+OncFVfxm5IsvQPy1MbLQKwIlYjPvTJQ=";
     })
   ]
   # fixes problem with openssl 1.1 dependency
@@ -40,11 +41,20 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isWindows [ ./disable-cert-store.patch ];
   configureFlags = [ "--disable-examples" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "High-level API for decoding and seeking in .opus files";
     homepage = "https://www.opus-codec.org/";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ taeer ];
+    pkgConfigModules = [
+      "opusfile"
+      "opusurl"
+    ];
   };
 })
