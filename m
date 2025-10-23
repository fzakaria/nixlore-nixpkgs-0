From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasilibc: disable libcxxhardeningfast and libcxxhardeningextensive
Date: Thu, 23 Oct 2025 22:09:14 +0000
Message-ID: <455043.patch.48f5334593a8@nixpkgs.nixlore.dev>
In-Reply-To: <455043@nixpkgs.nixlore.dev>
References: <455043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455043/commits/48f5334593a84e81f79315cf2dd474333de888d0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise libcxx build fails because predefined-macros.txt contains
unexpected `_LIBCPP_HARDENING_MODE`.

Fixes #454709
---
 pkgs/by-name/wa/wasilibc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index c5c5204454f7..219d639aadd7 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -19,6 +19,12 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  # These flags break pkgsCross.wasi32.llvmPackages.libcxx
+  hardeningDisable = [
+    "libcxxhardeningfast"
+    "libcxxhardeningextensive"
+  ];
+
   outputs = [
     "out"
     "dev"
