From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] libnftnl: 1.3.1 -> 1.3.2, nftables: 1.1.6 -> 1.1.7
Date: Sun, 06 Sep 2026 08:51:06 +0000
Message-ID: <560469.patch.d6642c8713c7@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469/commits/d6642c8713c79ccaf49d66328751c151d0cc832f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://git.netfilter.org/libnftnl/log/?h=libnftnl-1.3.2
- https://www.netfilter.org/projects/nftables/files/changes-nftables-1.1.7.txt
---
 pkgs/by-name/li/libnftnl/package.nix        |  4 ++--
 pkgs/os-specific/linux/nftables/default.nix | 26 ++-------------------
 2 files changed, 4 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/li/libnftnl/package.nix b/pkgs/by-name/li/libnftnl/package.nix
index c03a7d4d3623..d662e4f574da 100644
--- a/pkgs/by-name/li/libnftnl/package.nix
+++ b/pkgs/by-name/li/libnftnl/package.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.3.1";
+  version = "1.3.2";
   pname = "libnftnl";
 
   src = fetchurl {
     url = "https://netfilter.org/projects/libnftnl/files/libnftnl-${finalAttrs.version}.tar.xz";
-    hash = "sha256-YH2ijbpm+97M+O8Tld3tkHfo0Z8plfmk1FqcLwvP+6g=";
+    hash = "sha256-yXq8NAn4+jlrRGKyu38UejpHpN3JfPoLLxiJDJz96LA=";
   };
 
   configureFlags = lib.optional (
diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 675abcc38d7b..6ba71a0b4b8b 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -27,12 +27,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.1.6";
+  version = "1.1.7";
   pname = "nftables";
 
   src = fetchurl {
     url = "https://netfilter.org/projects/nftables/files/${pname}-${version}.tar.xz";
-    hash = "sha256-NykxvahVazEGNqL5AgrccQ+bq2b0fv4M6Qv/gArCUww=";
+    hash = "sha256-pvvwYNjU//ABUXorlPNWu0Nmv78Lo2Y2b50nzDjKpY8=";
   };
 
   patches = [
@@ -41,28 +41,6 @@ stdenv.mkDerivation rec {
       url = "https://lore.kernel.org/netfilter-devel/20241219231001.1166085-2-hi@alyssa.is/raw";
       hash = "sha256-7vMBIoDWcI/JBInYP5yYWp8BnYbATRfMTxqyZr2L9Sk=";
     })
-
-    # Following 4 commits fix reproducibility.
-    (fetchurl {
-      name = "0001-build-fix-.-configure-with-non-bash-shell.patch";
-      url = "https://git.netfilter.org/nftables/patch/?id=2e3c68f26d5bd60c8ea7467fa9018c282a7d8c47";
-      hash = "sha256-gJi6Q6mpURynzpnTFs1VJmZ+SpnNhyOrCzKarJmu/6w=";
-    })
-    (fetchurl {
-      name = "0002-build-simplify-the-instantation-of-nftversion.h.patch";
-      url = "https://git.netfilter.org/nftables/patch/?id=2a0ec8a7246e5c5eb85270e3d4de43e20a00c577";
-      hash = "sha256-gzlMHaZTXCqR8IcccIsLaMZie3CaMEPa4lnGr/x7b/o=";
-    })
-    (fetchurl {
-      name = "0003-build-generate-build-time-stamp-once-at-configure.patch";
-      url = "https://git.netfilter.org/nftables/patch/?id=b92571cc59ce49fdd9fe2daac9350529adfb2424";
-      hash = "sha256-03nexKi/tH1pGNor2/q+Q5ps9+YQRGBbR/DR164Efpo=";
-    })
-    (fetchurl {
-      name = "0004-build-support-SOURCE_DATE_EPOCH-for-build-time-stamp.patch";
-      url = "https://git.netfilter.org/nftables/patch/?id=ca86f206c92704170a295b8dc7a41f6448835dde";
-      hash = "sha256-vK/dsi9YXzEg2iShfbhnwlJJC27LTBA9fIjyJySoeFI=";
-    })
   ];
 
   nativeBuildInputs = [
