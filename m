From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: add missing `openssl` depend
Date: Sun, 28 Dec 2025 17:36:37 +0000
Message-ID: <474846.patch.65d2dc7a4b0a@nixpkgs.nixlore.dev>
In-Reply-To: <474846@nixpkgs.nixlore.dev>
References: <474846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474846/commits/65d2dc7a4b0a535f04edfa532f59b58a39f98b7f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=40863f4d6ef2c34bb00dd1070dfaf9d5f27a497e
added `BPF` program signing support. This bork `bpftools` build as:

    sign.c:16:10: fatal error: openssl/opensslv.h: No such file or directory
       16 | #include <openssl/opensslv.h>
          |          ^~~~~~~~~~~~~~~~~~~~
---
 pkgs/by-name/bp/bpftools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 0f2f39951445..b0ddef31f9f3 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -8,6 +8,7 @@
   libbfd,
   libbfd_2_38,
   elfutils,
+  openssl,
   readline,
   zlib,
   python3,
@@ -50,6 +51,7 @@ stdenv.mkDerivation rec {
     ++ [
       elfutils
       zlib
+      openssl
       readline
     ];
 
