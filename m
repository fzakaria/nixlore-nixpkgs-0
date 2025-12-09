From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sslsplit: make LIB*_BASE point to dev output
Date: Tue, 09 Dec 2025 16:31:46 +0000
Message-ID: <469339.patch.3d6f8e280110@nixpkgs.nixlore.dev>
In-Reply-To: <469339@nixpkgs.nixlore.dev>
References: <469339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469339/commits/3d6f8e280110a2dd166991135827991c9f97a3d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslsplit/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ss/sslsplit/package.nix b/pkgs/by-name/ss/sslsplit/package.nix
index 73ba386ae1cb..96101e75313e 100644
--- a/pkgs/by-name/ss/sslsplit/package.nix
+++ b/pkgs/by-name/ss/sslsplit/package.nix
@@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "PREFIX=$(out)"
-    "OPENSSL_BASE=${openssl.dev}"
-    "LIBEVENT_BASE=${libevent.dev}"
-    "LIBPCAP_BASE=${libpcap}"
-    "LIBNET_BASE=${libnet}"
+    "OPENSSL_BASE=${lib.getDev openssl}"
+    "LIBEVENT_BASE=${lib.getDev libevent}"
+    "LIBPCAP_BASE=${lib.getDev libpcap}"
+    "LIBNET_BASE=${lib.getDev libnet}"
   ];
 
   meta = with lib; {
