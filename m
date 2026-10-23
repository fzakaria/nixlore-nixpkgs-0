From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] libpng12: drop
Date: Fri, 23 Oct 2026 15:32:38 +0000
Message-ID: <577920.patch.cfd3490610d4@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/cfd3490610d49f5102f06a836c0836bb2df39236
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libpng12` was susceptible to various security issues [1].
All in-tree users I was able to check (as in, not broken and not unfree)
either work with unpinned `libpng` or don't actually depend on `libpng` at all.

[1] https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:libpng:libpng:1.2.59:-:*:*:*:*:*:*&resultType=records
---
 pkgs/by-name/li/libpng12/package.nix | 54 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/li/libpng12/package.nix

diff --git a/pkgs/by-name/li/libpng12/package.nix b/pkgs/by-name/li/libpng12/package.nix
deleted file mode 100644
index 62ffbf0cbdcb..000000000000
--- a/pkgs/by-name/li/libpng12/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  zlib,
-  testers,
-}:
-
-assert stdenv.hostPlatform == stdenv.buildPlatform -> zlib != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libpng";
-  version = "1.2.59";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
-    hash = "sha256-tGNfFbitzMitCTTupIXvWcxMriTQ8DAKmpQeUZdP/Mc=";
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace pngconf.h --replace-fail '<fp.h>' '<math.h>'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  propagatedBuildInputs = [ zlib ];
-
-  configureFlags = [ "--enable-static" ];
-
-  postInstall = ''mv "$out/bin" "$dev/bin"'';
-
-  passthru = {
-    inherit zlib;
-
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Official reference implementation for the PNG file format";
-    homepage = "http://www.libpng.org/pub/png/libpng.html";
-    license = lib.licenses.libpng;
-    maintainers = [ ];
-    branch = "1.2";
-    pkgConfigModules = [
-      "libpng"
-      "libpng12"
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 314853c9a6a8..1f24e45f00a4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1460,6 +1460,7 @@ mapAliases {
   libmusicbrainz3 = throw "libmusicbrainz3 has been removed as it was obsolete and unused"; # Added 2025-09-16
   libmusicbrainz5 = libmusicbrainz; # Added 2025-09-16
   libosmo-sccp = throw "'libosmo-sccp' has been renamed to/replaced by 'libosmo-sigtran'"; # Converted to throw 2025-10-27
+  libpng12 = "'libpng12' has been removed as it was suceptible to various security issues and long superseded by the libpng 1.6 ABI."; # Added 2026-10-23
   libpromhttp = throw "'libpromhttp' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-16
   libpseudo = throw "'libpseudo' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
   libpthreadstubs = libpthread-stubs; # Added 2025-02-04
