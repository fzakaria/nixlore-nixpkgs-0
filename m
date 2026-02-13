From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: add argon2
Date: Fri, 13 Feb 2026 16:00:08 +0000
Message-ID: <490147.patch.9f3abbfa39fb@nixpkgs.nixlore.dev>
In-Reply-To: <490147@nixpkgs.nixlore.dev>
References: <490147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490147/commits/9f3abbfa39fb6cca262a5ab5bf1c2cde07b168de
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/znc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/znc/default.nix b/pkgs/applications/networking/znc/default.nix
index 74715c49c1a4..10eee4404dcb 100644
--- a/pkgs/applications/networking/znc/default.nix
+++ b/pkgs/applications/networking/znc/default.nix
@@ -18,6 +18,8 @@
   withZlib ? true,
   zlib,
   withIPv6 ? true,
+  withArgon ? true,
+  libargon2,
   withDebug ? false,
   testers,
 }:
@@ -53,7 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withTcl tcl
   ++ lib.optional withCyrus cyrus_sasl
   ++ lib.optional withUnicode icu
-  ++ lib.optional withZlib zlib;
+  ++ lib.optional withZlib zlib
+  ++ lib.optional withArgon libargon2;
 
   configureFlags = [
     (lib.enableFeature withPerl "perl")
@@ -61,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.enableFeature withTcl "tcl")
     (lib.withFeatureAs withTcl "tcl" "${tcl}/lib")
     (lib.enableFeature withCyrus "cyrus")
+    (lib.enableFeature withArgon "argon")
   ]
   ++ lib.optionals (!withIPv6) [ "--disable-ipv6" ]
   ++ lib.optionals withDebug [ "--enable-debug" ];
