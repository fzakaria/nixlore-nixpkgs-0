From: "ncaq" <ncaq@ncaq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups: 2.4.19 -> 2.4.20
Date: Fri, 06 Nov 2026 12:12:03 +0000
Message-ID: <583991.patch.f599b290e9f0@nixpkgs.nixlore.dev>
In-Reply-To: <583991@nixpkgs.nixlore.dev>
References: <583991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583991/commits/f599b290e9f0d2f11751bf22031212921f85a8bb
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenPrinting/cups/releases/tag/v2.4.20

Drop the fetchpatch entries for CVE-2026-87875 and CVE-2026-87876,
which are included in this release.

This release also fixes the following vulnerabilities,
which were not patched in nixpkgs:

- CVE-2026-55480: the scheduler creates a predictable PPD temporary file without `O_EXCL`
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-jj94-x3qh-ffp9
- CVE-2026-61702: root-side banner file disclosure via an unvalidated request language
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-gq9p-4w7m-2f5g
- CVE-2026-55453: IPP backend status-line injection can rewrite the queue PPD
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-7hqf-mfhx-7r3v
- CVE-2026-55467: fax option values bypass the CVE-2026-34980 control-character sanitizer
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-69qc-prxg-h2c7
- CVE-2026-105326: argument injection into sendmail from the mailto notifier
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-r4wf-366f-f6g3
- GHSA-7j85-5r23-xhvh: read-only IPP attribute filter bypass leads to persistent DoS
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-7j85-5r23-xhvh
- GHSA-w9hj-hq9p-m7f6: malformed IPP attribute names bypass the CVE-2026-34980 mitigations
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-w9hj-hq9p-m7f6
- GHSA-qqm8-4q5h-jg55: NULL pointer dereference in `cupsdCheckJobs` after temporary printer deletion
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-qqm8-4q5h-jg55
- GHSA-fw7q-ww8w-phx8: `job-presets-supported` values allow PPD filter injection
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-fw7q-ww8w-phx8
- GHSA-wjc4-qhjr-5m5x: unauthenticated DoS via repeated IPP group tags
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-wjc4-qhjr-5m5x
- GHSA-gj33-wxpv-6fgg: TOCTOU in the scheduler's startup permission checks
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-gj33-wxpv-6fgg
- GHSA-pwg4-pv39-8c22: double free in class management
  https://github.com/OpenPrinting/cups/security/advisories/GHSA-pwg4-pv39-8c22

Targets staging because cups is a dependency of the Darwin stdenv bootstrap.
It is also a dependency of gtk3 and qtbase.

Assisted-by: Claude Code (claude-fable-5-1)
---
 pkgs/by-name/cu/cups/package.nix | 28 ++--------------------------
 1 file changed, 2 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 4b981d44c477..2a39faf06a7e 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   pkg-config,
   removeReferencesTo,
   testers,
@@ -27,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.19";
+  version = "2.4.20";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-ggmEsSpn+YcFeFquLdE0f+CsCXgoAB1Fg/9kV0rtY4k=";
+    hash = "sha256-q02c1/PlgGAJHSsklyIj1kAWdfEcSbZav09u8x3qIv8=";
   };
 
   __structuredAttrs = true;
@@ -44,29 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2026-87875.patch";
-      url = "https://github.com/OpenPrinting/cups/commit/2b1dc178a2d2325135b855142e384f4e8c42d8e4.patch";
-      excludes = [ "CHANGES.md" ];
-      hash = "sha256-WHw/UWyUuYEBC6TRADpw+BBCaCts9Nd0jS9qsQHTBMo=";
-    })
-    (fetchpatch {
-      url = "https://github.com/OpenPrinting/cups/commit/76b515154ce6264dae6d7cc44915d85e0e5fa0f4.patch";
-      hash = "sha256-KtwcB4KrFmsLbtAz6u593qxbnozW2Vb/I9yX36gZTd0=";
-    })
-    (fetchpatch {
-      url = "https://github.com/OpenPrinting/cups/commit/526adb34fe87f7f0cf5f63ae26751c1afa36a5d6.patch";
-      hash = "sha256-Pg2xbCXalbvDvv5iI19MrjpOTW03XLKfEHN+lhImG1U=";
-    })
-    (fetchpatch {
-      name = "CVE-2026-87876.patch";
-      url = "https://github.com/OpenPrinting/cups/commit/88e67c00c130a45f3a1edf36686f7a0b2982fef8.patch";
-      excludes = [ "CHANGES.md" ];
-      hash = "sha256-gohcRO93JE2ldF5uPbR0re9NYxb13AeVn4b/qYsQGaE=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace cups/testfile.c \
       --replace 'cupsFileFind("cat", "/bin' 'cupsFileFind("cat", "${coreutils}/bin'
