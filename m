From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] w3m: Fix build with gcc=15
Date: Mon, 18 Aug 2025 12:56:48 +0000
Message-ID: <434728.patch.4e2d61f0a106@nixpkgs.nixlore.dev>
In-Reply-To: <434728@nixpkgs.nixlore.dev>
References: <434728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434728/commits/4e2d61f0a10650a627c7d5fef502515b0ea39ca3
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/w3/w3m/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 7e26071c6dc6..f33cbede5407 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -105,6 +105,9 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-ssl=${openssl.dev}"
     "--with-gc=${boehmgc.dev}"
+    # The code won't compile in c23 mode.
+    # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
+    "CFLAGS=-std=gnu17"
   ]
   ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     "ac_cv_func_setpgrp_void=${if stdenv.hostPlatform.isBSD then "no" else "yes"}"
