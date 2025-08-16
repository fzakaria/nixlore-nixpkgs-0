From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biber: skip impossible tests on 32bit systems
Date: Sat, 16 Aug 2025 12:06:13 +0000
Message-ID: <434211.patch.3615a9dfc12a@nixpkgs.nixlore.dev>
In-Reply-To: <434211@nixpkgs.nixlore.dev>
References: <434211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434211/commits/3615a9dfc12af66518f308d2696f78d8ae838076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

biber has some tests with bibliography entries that have the year
17000002 and -17000002 etc. Such dates are not representable with 32bit
integer values and thus break on such systems. Users of 32bit systems
should expect such problems, additionally such bibliography entries seem
very unlikely in the wild. Let's follow Gentoo and Alpine in ignoring
these test failures.
---
 pkgs/by-name/bi/biber/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bi/biber/package.nix b/pkgs/by-name/bi/biber/package.nix
index 0d6dbed84676..ccc47ea66539 100644
--- a/pkgs/by-name/bi/biber/package.nix
+++ b/pkgs/by-name/bi/biber/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   perlPackages,
   shortenPerlShebang,
   texlive,
@@ -15,6 +16,15 @@ perlPackages.buildPerlModule {
 
   src = "${biberSource}/source/bibtex/biber/biblatex-biber.tar.gz";
 
+  # Test suite checks years that are out of range with 32bit integers
+  patches = lib.optionals stdenv.hostPlatform.is32bit [
+    (fetchpatch {
+      name = "biber-skip-64bit-only-tests.patch";
+      url = "https://raw.githubusercontent.com/gentoo/gentoo/65871ad2d20b8ab39caf25a0aaec3ab95fbcf511/dev-tex/biber/files/biber-2.16-disable-64bit-only-tests.patch";
+      hash = "sha256-6Tbp62uZuFPoSKZrXerObg+gcSyLwC66IAcvcP+KcHM=";
+    })
+  ];
+
   buildInputs = with perlPackages; [
     autovivification
     BusinessISBN
