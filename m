From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntopng: apply patch for CVE-2026-86091 CVE-2026-86090
Date: Sun, 06 Sep 2026 05:56:16 +0000
Message-ID: <560432.patch.14d1048f0332@nixpkgs.nixlore.dev>
In-Reply-To: <560432@nixpkgs.nixlore.dev>
References: <560432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560432/commits/14d1048f0332a75e7ab74c8b0c1f2d6f05de338d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98df70349e72dfba2fc16dbd9d6c70a15d2e35bc)
---
 pkgs/by-name/nt/ntopng/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/nt/ntopng/package.nix b/pkgs/by-name/nt/ntopng/package.nix
index fad390040f40..66925afc51a2 100644
--- a/pkgs/by-name/nt/ntopng/package.nix
+++ b/pkgs/by-name/nt/ntopng/package.nix
@@ -24,6 +24,7 @@
   which,
   zeromq,
   cmake,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,6 +39,15 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Fix CVE-2026-86091 CVE-2026-86090
+    (fetchpatch {
+      name = "CVE-2026-86090-CVE-2026-86091.patch";
+      url = "https://github.com/ntop/ntopng/commit/7d830f31af367745431c5d92e2e82fc432f6bdd8.patch";
+      hash = "sha256-8N0q/Ekd5ni1jxZh8Jatipz+z57r1jqu/77o/oI/FuE=";
+    })
+  ];
+
   preConfigure = ''
     substituteInPlace Makefile.in \
       --replace "/bin/rm" "rm"
