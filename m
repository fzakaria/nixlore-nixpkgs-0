From: "Ben Luca Behring" <b.behring@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unzip: fetch Debian patches from snapshot.debian.org
Date: Tue, 01 Dec 2026 15:21:07 +0000
Message-ID: <596146.patch.28690910f365@nixpkgs.nixlore.dev>
In-Reply-To: <596146@nixpkgs.nixlore.dev>
References: <596146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596146/commits/28690910f365dec32204aab27b2b518ad087657c
X-GitHub-Login: bxn-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 pkgs/by-name/un/unzip/package.nix | 84 +++++++------------------------
 1 file changed, 18 insertions(+), 66 deletions(-)

diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index c1f3d9b7812d..f66076852e56 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -2,13 +2,20 @@
   lib,
   stdenv,
   fetchurl,
-  fetchDebianPatch,
+  fetchzip,
   bzip2,
   bashNonInteractive,
   enableNLS ? false,
   libnatspec,
 }:
 
+let
+  # Debian Sources drops superseded unstable revisions.
+  debian = (fetchzip.override { withUnzip = false; }) {
+    url = "https://snapshot.debian.org/archive/debian/20260810T202458Z/pool/main/u/unzip/unzip_6.0-31.debian.tar.xz";
+    hash = "sha256-+cbTlv5BR5HPH3LbND5Dlr1hc7X/S0eC0vdVBZtQHN8=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "unzip";
   version = "6.0";
@@ -35,26 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./CVE-2014-9636.diff
     ./CVE-2015-7696.diff
     ./CVE-2015-7697.diff
-    (fetchDebianPatch {
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "cve-2014-9913-unzip-buffer-overflow.patch";
-      hash = "sha256-UV0n33iLzTd7irfOZIm1GsHpIHj8OFQOyMRgpla0vy4=";
-    })
-    (fetchDebianPatch {
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "cve-2016-9844-zipinfo-buffer-overflow.patch";
-      hash = "sha256-9POOO+jJpa4yF2ovBN42UeGdRSoKLAXqQJeb6CR1wQQ=";
-    })
+    "${debian}/patches/cve-2014-9913-unzip-buffer-overflow.patch"
+    "${debian}/patches/cve-2016-9844-zipinfo-buffer-overflow.patch"
     ./CVE-2018-18384.patch
     ./dont-hardcode-cc.patch
-    (fetchDebianPatch {
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "cve-2018-1000035-unzip-buffer-overflow.patch";
-      hash = "sha256-d6kewEGQZXzKftFqN5MoqVhM6g1uTM5knzukcZCGY28=";
-    })
+    "${debian}/patches/cve-2018-1000035-unzip-buffer-overflow.patch"
     (fetchurl {
       url = "https://github.com/madler/unzip/commit/41beb477c5744bc396fa1162ee0c14218ec12213.patch";
       name = "CVE-2019-13232-1.patch";
@@ -70,61 +62,21 @@ stdenv.mkDerivation (finalAttrs: {
       name = "CVE-2019-13232-3.patch";
       sha256 = "1jvs7dkdqs97qnsqc6hk088alhv8j4c638k65dbib9chh40jd7pf";
     })
-    (fetchDebianPatch {
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "initialize-the-symlink-flag.patch";
-      hash = "sha256-C+QiqxKRK9xehfDMCrMrZRJsI3ycF1jdv+vYTITUzNI=";
-    })
-    (fetchDebianPatch {
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "cve-2022-0529-and-cve-2022-0530.patch";
-      hash = "sha256-s9q/GDbaq6gkKFUwBoBShgQHp/N3I0LV0ePNtodKJd8=";
-    })
+    "${debian}/patches/initialize-the-symlink-flag.patch"
+    "${debian}/patches/cve-2022-0529-and-cve-2022-0530.patch"
     # Clang 16 makes implicit declarations an error by default for C99 and newer, causing the
     # configure script to fail to detect errno and the directory libraries on Darwin.
     ./implicit-declarations-fix.patch
     ./CVE-2021-4217.patch
     # The next two patches are prerequisites for can-2026-2034440.patch, but are
     # also useful in their own right.
-    (fetchDebianPatch {
-      # https://bugs.debian.org/689212
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "fix-uid-gid-handling.patch";
-      hash = "sha256-jMLUyZcEdGxiz/RmhJbHKaZgH6MNno2WHCAx14aRTDM=";
-    })
-    (fetchDebianPatch {
-      # https://bugs.debian.org/842993
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "restore-unix-timestamps-accurately.patch";
-      hash = "sha256-nD3CZkz2+DoOIBCngyK5Aw1UHPfZwxIzMxA+ouAe6gE=";
-    })
+    "${debian}/patches/fix-uid-gid-handling.patch" # https://bugs.debian.org/689212
+    "${debian}/patches/restore-unix-timestamps-accurately.patch" # https://bugs.debian.org/842993
     # The three patches below patch this vulnerability:
     # https://www.debian.org/security/2026/dsa-6440
-    (fetchDebianPatch {
-      # https://bugs.debian.org/1142904
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "can-2026-2034440.patch";
-      hash = "sha256-PrJ5DhVFTIUDTEtF5UC+x2a847oM5SwYz6OdlG95fZw=";
-    })
-    (fetchDebianPatch {
-      # https://bugs.debian.org/1142905
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "can-2026-2034443.patch";
-      hash = "sha256-lMrngOnBLGFJEzI0oTdYwWX+AMxL7d9951vpjQUpvLc=";
-    })
-    (fetchDebianPatch {
-      # https://bugs.debian.org/1142906
-      inherit (finalAttrs) pname version;
-      debianRevision = "31";
-      patch = "can-2026-2034442.patch";
-      hash = "sha256-3rXixqyb0WmUnBIoejXa2J/xodxoe9B87ql6E6K8r3s=";
-    })
+    "${debian}/patches/can-2026-2034440.patch" # https://bugs.debian.org/1142904
+    "${debian}/patches/can-2026-2034443.patch" # https://bugs.debian.org/1142905
+    "${debian}/patches/can-2026-2034442.patch" # https://bugs.debian.org/1142906
   ]
   ++ lib.optional enableNLS (fetchurl {
     url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/app-arch/unzip/files/unzip-6.0-natspec.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
