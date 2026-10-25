From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfitsio: add patch to remediate CVE-2026-115504
Date: Sun, 25 Oct 2026 09:06:44 +0000
Message-ID: <578692.patch.9568de1138df@nixpkgs.nixlore.dev>
In-Reply-To: <578692@nixpkgs.nixlore.dev>
References: <578692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578692/commits/9568de1138df9735d5ee7e9f3e6e1ffe2d7b9202
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #577792
Co-authored-by: Fabián Heredia Montiel <fabianhjr@protonmail.com>
---
 pkgs/by-name/cf/cfitsio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 2499a2c4159c..2159a261404b 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   gitUpdater,
   cmake,
   bzip2,
@@ -20,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-k05ylMYf+hsYur3BgNAweMeDc89rsBBtie+P7bd+7qg=";
   };
 
+  patches = [
+    # fix for CVE-2026-115504 can be removed with next release
+    (fetchpatch {
+      url = "https://github.com/heasarc/cfitsio/commit/113781d8aa442cf8d3c27295d9084674b8b039f2.patch";
+      hash = "sha256-Je+z9a0ySQ93vfgGSr/PuqtxY3qPsmuOwVwsTQ3nfyY=";
+    })
+  ];
+
   outputs = [
     "bin"
     "dev"
