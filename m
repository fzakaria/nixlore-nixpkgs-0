From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlisp: change upstream to Debian
Date: Tue, 28 Apr 2026 01:29:45 +0000
Message-ID: <514276.patch.6958643cd7fd@nixpkgs.nixlore.dev>
In-Reply-To: <514276@nixpkgs.nixlore.dev>
References: <514276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514276/commits/6958643cd7fd34eeab7efc5c9ee83c32e67b5baa
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newlisp/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
index d6cda77945ba..1742b4feecd2 100644
--- a/pkgs/by-name/ne/newlisp/package.nix
+++ b/pkgs/by-name/ne/newlisp/package.nix
@@ -6,12 +6,13 @@
   readline,
 }:
 
+# FIXME: The original upstream `www.newlisp.org` does not resolve.
 stdenv.mkDerivation (finalAttrs: {
   pname = "newlisp";
   version = "10.7.5";
 
   src = fetchurl {
-    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";
+    url = "http://deb.debian.org/debian/pool/main/n/newlisp/newlisp_${finalAttrs.version}.orig.tar.gz";
     hash = "sha256-3C0P9lHCsnW8SvOvi6WYUab7bh6t3CCudftgsekBJuw=";
   };
 
@@ -39,9 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       already built in. This includes networking functions, support for
       distributed and multicore processing, and Bayesian statistics.
     '';
-    homepage = "https://www.newlisp.org/";
-    downloadPage = "https://www.newlisp.org/downloads/";
-    changelog = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}/doc/CHANGES";
+    downloadPage = "https://packages.debian.org/trixie/source/newlisp";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ rc-zb ];
     mainProgram = "newlisp";
