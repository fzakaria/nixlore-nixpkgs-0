From: "Stefan Kempinger" <kempinger@ins.jku.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: fix yescrypt cracking
Date: Mon, 01 Jun 2026 23:47:03 +0000
Message-ID: <526933.patch.358a1a0bed74@nixpkgs.nixlore.dev>
In-Reply-To: <526933@nixpkgs.nixlore.dev>
References: <526933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526933/commits/358a1a0bed74eaa422a5e34683353024f2554a10
X-GitHub-Login: CrazyChaoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/john/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 9c216258523e..e691e3546eb1 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -18,6 +18,7 @@
   withOpenCL ? true,
   opencl-headers,
   ocl-icd,
+  libxcrypt-legacy,
   # include non-free ClamAV unrar code
   enableUnfree ? false,
   replaceVars,
@@ -65,6 +66,8 @@ stdenv.mkDerivation {
   configureFlags = [
     "--disable-native-tests"
     "--with-systemwide"
+    "LDFLAGS=-L${libxcrypt-legacy}/lib"
+    "CPPFLAGS=-I${libxcrypt-legacy}/include"
   ]
   ++ lib.optionals (!enableUnfree) [ "--without-unrar" ];
 
@@ -77,6 +80,7 @@ stdenv.mkDerivation {
     zlib
     libpcap
     re2
+    libxcrypt-legacy
   ]
   ++ lib.optionals withOpenCL [
     opencl-headers
