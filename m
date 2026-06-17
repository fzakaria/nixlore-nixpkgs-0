From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] minimal-bootstrap.gcc10: Use wrapper
Date: Wed, 17 Jun 2026 10:55:47 +0000
Message-ID: <532618.patch.804b8a84fa95@nixpkgs.nixlore.dev>
In-Reply-To: <532618@nixpkgs.nixlore.dev>
References: <532618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532618/commits/804b8a84fa952f788ca8f81e62c716c0455ed3b3
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d7fe80400282..4096a1d927ee 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -150,11 +150,21 @@ lib.makeScope
           gnutar = gnutar-musl;
         };
 
-        gcc10 = callPackage ./gcc/10.nix {
+        gcc10-unwrapped = callPackage ./gcc/10.nix {
           gcc = gcc46-cxx;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
         };
+        gcc10 = callPackage ./gcc/wrapper.nix {
+          gcc-unwrapped = gcc10-unwrapped;
+          bash-build = bash;
+          libc = musl;
+          libgcc = gcc10-unwrapped;
+          libstdcxx = gcc10-unwrapped;
+          targetPlatform = hostPlatform;
+          dynamicLinkerGlob = "${musl}/lib/libc.so";
+          staticLibgcc = true;
+        };
 
         gcc-latest-unwrapped = callPackage ./gcc/latest.nix {
           gcc = gcc10;
