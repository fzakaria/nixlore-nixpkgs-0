From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imake: add support for riscv and loongarch
Date: Sun, 14 Sep 2025 09:45:46 +0000
Message-ID: <442869.patch.daf339296fec@nixpkgs.nixlore.dev>
In-Reply-To: <442869@nixpkgs.nixlore.dev>
References: <442869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442869/commits/daf339296fecabf9375ec2d56fffc9e580a53ffe
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imake/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/im/imake/package.nix b/pkgs/by-name/im/imake/package.nix
index 7cb1ec18db4c..1c9aaf45ee93 100644
--- a/pkgs/by-name/im/imake/package.nix
+++ b/pkgs/by-name/im/imake/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   tradcpp,
   xorg-cf-files,
   pkg-config,
@@ -37,6 +38,16 @@ stdenv.mkDerivation (finalAttrs: {
     # ELF interpreter path. (Which arguably, is a bug in its own.)
     # (copied from the commit message on 0100b270694ecab8aaa13fa5f3d30639b50d7777)
     ./cc-wrapper-uberhack.patch
+    # Add support for RISC-V
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/util/imake/-/commit/a37ee515742f58359b4248742fa06d504f2dce1b.patch";
+      hash = "sha256-2aoXBm1JmNjS5vqGKEyX/qYUVJ8kYIzh/eq3WKU3uQ4=";
+    })
+    # Add support for LoongArch
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/util/imake/-/commit/b4d568b7aa2db5525f63b1bc9486dc5e2ed36bd0.patch";
+      hash = "sha256-m35H3v5IFslqx5QaszPFAJ+g2HfDYyxbX+h+7/8/59M=";
+    })
   ];
 
   strictDeps = true;
