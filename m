From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libgda5
Date: Fri, 19 Dec 2025 13:29:51 +0000
Message-ID: <433945.c3675097611@nixpkgs.nixlore.dev>
In-Reply-To: <433945@nixpkgs.nixlore.dev>
References: <433945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433945#issuecomment-3675097611
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into this on 25.11 while trying out [sequeler](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/se/sequeler/package.nix)

here's the fix:
`./0002-am-iconv-fix.patch`
```diff
--- a/m4/mdbtools.m4
+++ b/m4/mdbtools.m4
@@ -250,7 +250,7 @@
     if test "x$use_syst_mdb" = "xyes"; then
         _MDBTOOLS_CHECK_INTERNAL([$1],[$2],[$3])
     else
-        AM_ICONV
+        AX_ICONV
         AM_CONDITIONAL(MDB, true)
         AM_CONDITIONAL(MDBEMBEDDED, true)
         AC_DEFINE(MDB_BIND_COLUMN_FOUR_ARGS,[1],[define if mdb_bind_column accepts four args])

```
and the package definition changes accordingly:
```diff
--- a/pkgs/development/libraries/libgda/5.x.nix
+++ b/pkgs/development/libraries/libgda/5.x.nix
@@ -46,6 +46,7 @@
 
     # Fix configure detection of features with c99.
     ./0001-gcc14-fix.patch
+    ./0002-am-iconv-fix.patch
   ];
 
   nativeBuildInputs = [

```
This uses the macro from autoconf-archive. If we want to avoid patching like this, the other option would be to use `autopoint` from modern gettext before the `autoreconfPhase`. I haven't explored that.

I can open a PR with this if acceptable.
