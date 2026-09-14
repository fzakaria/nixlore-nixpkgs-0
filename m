From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sngrep: migrate to pcre2
Date: Mon, 14 Sep 2026 10:19:53 +0000
Message-ID: <563160.patch.0f4789c19bbd@nixpkgs.nixlore.dev>
In-Reply-To: <563160@nixpkgs.nixlore.dev>
References: <563160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563160/commits/0f4789c19bbd3db0533adb7c4a522c1f8698f6f3
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit edd126c3c2b9df389240d019094f4b3c7f978e8c)
---
 pkgs/by-name/sn/sngrep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index a0033a48bfa5..deebfc26441b 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -8,7 +8,7 @@
   libpcap,
   ncurses,
   openssl,
-  pcre,
+  pcre2,
   pkg-config,
 }:
 
@@ -34,11 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     libpcap
     ncurses
     openssl
-    pcre
+    pcre2
   ];
 
   configureFlags = [
-    "--with-pcre"
+    "--with-pcre2"
     "--enable-unicode"
     "--enable-ipv6"
     "--enable-eep"
