From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-zlib: fix path to zlib
Date: Sat, 07 Mar 2026 09:32:48 +0000
Message-ID: <497498.c4016090486@nixpkgs.nixlore.dev>
In-Reply-To: <497498@nixpkgs.nixlore.dev>
References: <497498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497498#issuecomment-4016090486
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they expect shared objects in libdir then I'd argue it's an upstream bug and it would be preferable to send them a patch like this one:

```diff
diff --git a/configure.ac b/configure.ac
index dc2534d..dc5726e 100644
--- a/configure.ac
+++ b/configure.ac
@@ -30,7 +30,7 @@ fi
 
 PKG_CHECK_MODULES([LIBZ], [zlib])
 AC_MSG_CHECKING([libz library directory])
-PKG_CHECK_VAR([LIBZ_LIBDIR], [zlib], [libdir])
+PKG_CHECK_VAR([LIBZ_LIBDIR], [zlib], [sharedlibdir])
 AC_MSG_RESULT([$LIBZ_LIBDIR])
 AS_IF([test "x$LIBZ_LIBDIR" = "x"], [
   AC_MSG_FAILURE([Unable to identify libz lib path.])
```
