From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: add patches for CVE-2026-14968 and CVE-2026-18448
Date: Wed, 09 Dec 2026 13:27:39 +0000
Message-ID: <599829.patch.60c1a73ee230@nixpkgs.nixlore.dev>
In-Reply-To: <599829@nixpkgs.nixlore.dev>
References: <599829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599829/commits/60c1a73ee2304aeb4c8bbb415a818af1d15ccb1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tianocore/edk2/security/advisories/GHSA-979r-6wfh-gq4h
https://github.com/tianocore/edk2/security/advisories/GHSA-7v86-66vf-h88j

fixes #586751

(cherry picked from commit 0fbc19a20a1322e81b60ac38e4e3ea98dd8cc394)
---
 pkgs/by-name/ed/edk2/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 698bcce5870e..43be6a45d98d 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -54,6 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
 
     patches = [
       ./fix-cross-compilation-antlr-dlg.patch
+      (fetchpatch {
+        url = "https://github.com/tianocore/edk2/pull/13444.patch";
+        name = "CVE-2026-14968.patch";
+        hash = "sha256-7hxHfjVN/ONACdjcEaLwmDfG03WgTuuCtS1H1+uhHCI=";
+      })
+      (fetchpatch {
+        url = "https://github.com/tianocore/edk2/pull/13478.patch";
+        name = "CVE-2026-18448.patch";
+        hash = "sha256-XO8v0NhoIE/Dgwnc82QHOtK24iMv+CEvTmQqPdLDTHM=";
+      })
     ];
 
     postPatch = ''
