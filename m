From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] unzip: add patches for DSA-6440-1
Date: Fri, 04 Dec 2026 11:44:50 +0000
Message-ID: <597473.patch.ba78a16018d0@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/ba78a16018d0fa392f1e3fc5d3e7422a8b1b07b2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114450.S-ps5WhZWE3cgJ3f6r7LVBP9sC6u73NpZpUFVfRo_18@z>

Apply the fixes Debian shipped with DSA-6440-1:

- https://bugs.debian.org/1142904
- https://bugs.debian.org/1142905
- https://bugs.debian.org/1142906

We pull in some additional bug fix patches to make the security
patches apply cleanly.

See: https://www.debian.org/security/2026/dsa-6440
(cherry picked from commit d87a3893cc236b751bab07ed177de2bc894e4b10)
---
 pkgs/by-name/un/unzip/package.nix | 39 +++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index b7fadb0c48a7..c1f3d9b7812d 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -86,6 +86,45 @@ stdenv.mkDerivation (finalAttrs: {
     # configure script to fail to detect errno and the directory libraries on Darwin.
     ./implicit-declarations-fix.patch
     ./CVE-2021-4217.patch
+    # The next two patches are prerequisites for can-2026-2034440.patch, but are
+    # also useful in their own right.
+    (fetchDebianPatch {
+      # https://bugs.debian.org/689212
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "fix-uid-gid-handling.patch";
+      hash = "sha256-jMLUyZcEdGxiz/RmhJbHKaZgH6MNno2WHCAx14aRTDM=";
+    })
+    (fetchDebianPatch {
+      # https://bugs.debian.org/842993
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "restore-unix-timestamps-accurately.patch";
+      hash = "sha256-nD3CZkz2+DoOIBCngyK5Aw1UHPfZwxIzMxA+ouAe6gE=";
+    })
+    # The three patches below patch this vulnerability:
+    # https://www.debian.org/security/2026/dsa-6440
+    (fetchDebianPatch {
+      # https://bugs.debian.org/1142904
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "can-2026-2034440.patch";
+      hash = "sha256-PrJ5DhVFTIUDTEtF5UC+x2a847oM5SwYz6OdlG95fZw=";
+    })
+    (fetchDebianPatch {
+      # https://bugs.debian.org/1142905
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "can-2026-2034443.patch";
+      hash = "sha256-lMrngOnBLGFJEzI0oTdYwWX+AMxL7d9951vpjQUpvLc=";
+    })
+    (fetchDebianPatch {
+      # https://bugs.debian.org/1142906
+      inherit (finalAttrs) pname version;
+      debianRevision = "31";
+      patch = "can-2026-2034442.patch";
+      hash = "sha256-3rXixqyb0WmUnBIoejXa2J/xodxoe9B87ql6E6K8r3s=";
+    })
   ]
   ++ lib.optional enableNLS (fetchurl {
     url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/app-arch/unzip/files/unzip-6.0-natspec.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
