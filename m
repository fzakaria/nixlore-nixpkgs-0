From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {findutils,gnumake,gzip,less}: adopt, cleanup
Date: Sat, 27 Dec 2025 01:18:02 +0000
Message-ID: <474210.c3693544183@nixpkgs.nixlore.dev>
In-Reply-To: <474210@nixpkgs.nixlore.dev>
References: <474210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474210#issuecomment-3693544183
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, I don't want to have this merged with the passthru.test failing, and don't want to wait for staging.

So, I will drop the commit with the passthru test, and make a separate PR once the issue is resolved one way or another.

For posterity, the patch I am dropping is:
```
From c916e1d95f383f18daaf5b0037edf90a18824d67 Mon Sep 17 00:00:00 2001
From: Michael Daniels <mdaniels5757@gmail.com>
Date: Thu, 25 Dec 2025 17:28:41 -0500
Subject: [PATCH] gzip: add passthru test

---
 pkgs/tools/compression/gzip/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index a9661f71339f..f83e17bdaaac 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -6,6 +6,10 @@
   updateAutotoolsGnuConfigScriptsHook,
   runtimeShellPackage,
   directoryListingUpdater,
+  # Tests
+  gzip,
+  less,
+  perl,
 }:

 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -45,6 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
     "ZLESS_PROG=zless"
   ];

+  nativeCheckInputs = [
+    less
+    perl
+  ];
+  doCheck = false;
+
   # Many gzip executables are shell scripts that depend upon other gzip
   # executables being in $PATH.  Rather than try to re-write all the
   # internal cross-references, just add $out/bin to PATH at the top of
@@ -62,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';

   passthru = {
+    tests.makecheck = gzip.overrideAttrs { doCheck = true; };
     updateScript = directoryListingUpdater {
       inherit (finalAttrs) pname version;
       url = "https://ftp.gnu.org/gnu/gzip/";
--
2.51.2
```
