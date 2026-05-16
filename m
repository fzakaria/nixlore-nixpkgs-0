From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gloox: cleaner buildinputs
Date: Sat, 16 May 2026 02:32:38 +0000
Message-ID: <520703.patch.8d87f68c7d51@nixpkgs.nixlore.dev>
In-Reply-To: <520703@nixpkgs.nixlore.dev>
References: <520703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520703/commits/8d87f68c7d518df8993360f1e355b60f225f56b9
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gloox/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/gloox/package.nix b/pkgs/by-name/gl/gloox/package.nix
index f81fadc6d8f5..f3f1e499fe85 100644
--- a/pkgs/by-name/gl/gloox/package.nix
+++ b/pkgs/by-name/gl/gloox/package.nix
@@ -43,11 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
         $'#include <ctime>\n#include <stdio.h>'
   '';
 
-  buildInputs =
-    [ ]
-    ++ lib.optional zlibSupport zlib
-    ++ lib.optional sslSupport openssl
-    ++ lib.optional idnSupport libidn;
+  buildInputs = lib.flatten [
+    (lib.optional zlibSupport zlib)
+    (lib.optional sslSupport openssl)
+    (lib.optional idnSupport libidn)
+  ];
 
   meta = {
     description = "Portable high-level Jabber/XMPP library for C++";
