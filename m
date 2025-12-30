From: "Mirco Bauer" <meebey@meebey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smuxi: fix build
Date: Tue, 30 Dec 2025 11:58:28 +0000
Message-ID: <475290.patch.5b1f120da2eb@nixpkgs.nixlore.dev>
In-Reply-To: <475290@nixpkgs.nixlore.dev>
References: <475290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475290/commits/5b1f120da2eb70428d74d1e8c13a411b8a236676
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build error:

    Running aclocal -I m4  ...
    configure.ac:117: warning: macro 'AM_GNU_GETTEXT' not found in library
    configure.ac:118: warning: macro 'AM_GNU_GETTEXT_VERSION' not found in library
    ...
    configure.ac:762: the top level
    configure.ac:117: error: possibly undefined macro: AM_GNU_GETTEXT
    	  If this token and others are legitimate, please use m4_pattern_allow.
    	  See the Autoconf documentation.
    configure.ac:118: error: possibly undefined macro: AM_GNU_GETTEXT_VERSION
    ...
    checking for XML::Parser... ok
    ./configure: line 3892: syntax error near unexpected token `external'
    ./configure: line 3892: `AM_GNU_GETTEXT(external)'
    error: Cannot build '/nix/store/y3jqbgi6415mbkjh0102ip693hhxgy0l-smuxi-unstable-2024-04-14.drv'.
    	   Reason: builder failed with exit code 2.

Which is caused by the gettext package to no longer automatically
include the macro that smuxi requires during aclocal. Thus we simply
pass the gettext macro path to autogen.sh

(cherry picked from commit 861954158bcb2dc9a73ad23b727e10c0ee5c7183)
---
 pkgs/by-name/sm/smuxi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smuxi/package.nix b/pkgs/by-name/sm/smuxi/package.nix
index 9bb651dfb673..bda6517471dd 100644
--- a/pkgs/by-name/sm/smuxi/package.nix
+++ b/pkgs/by-name/sm/smuxi/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
-    NOCONFIGURE=1 NOGIT=1 ./autogen.sh
+    NOCONFIGURE=1 NOGIT=1 ACLOCAL_FLAGS="-I ${gettext}/share/gettext/m4" ./autogen.sh
   '';
 
   configureFlags = [
