From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swt
Date: Wed, 31 Dec 2025 10:08:07 +0000
Message-ID: <459322.c3701887267@nixpkgs.nixlore.dev>
In-Reply-To: <459322@nixpkgs.nixlore.dev>
References: <459322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459322#issuecomment-3701887267
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even more errors after gcc15 update; -Wno-error is not enough
```

os.c:9910:21: error: too many arguments to function '(jint (*)(void))arg0'; expected 0, have 3
 9910 |         rc = (jint)((jint (*)())arg0)(arg1, arg2, arg3);
      |                    ~^~~~~~~~~~~~~~~~~ ~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_OS_Call__JJJ':
os.c:9922:21: error: too many arguments to function '(jint (*)(void))arg0'; expected 0, have 2
 9922 |         rc = (jint)((jint (*)())arg0)(arg1, arg2);
      |                    ~^~~~~~~~~~~~~~~~~ ~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_OS_XCheckIfEvent':
os.c:10316:71: error: passing argument 3 of 'XCheckIfEvent' from incompatible pointer type [-Wincompatible-pointer-types]
10316 |         rc = (jboolean)XCheckIfEvent((Display *)arg0, (XEvent *)arg1, (Bool (*)())arg2, (XPointer)arg3);
      |                                                                       ^~~~~~~~~~~~~~~~
      |                                                                       |
      |                                                                       int (*)(void)
In file included from /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkx.h:30,
                 from /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtksocket.h:34,
                 from /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkx.h:29,
                 from os.h:60:
/nix/store/vx5qrqwr1600p7db7ahykcgqbakk7gzc-libx11-1.8.12-dev/include/X11/Xlib.h:2105:5: note: expected 'int (*)(Display *, XEvent *, char *)' but argument is of type 'int (*)(void)'
 2105 |     Bool (*) (
      |     ^
os.c: In function 'Java_org_eclipse_swt_internal_gtk_OS_call__JJJJJ':
os.c:10528:22: error: too many arguments to function '(jlong (*)(void))arg0'; expected 0, have 4
10528 |         rc = (jlong)((jlong (*)())arg0)(arg1, arg2, arg3, arg4);
      |                     ~^~~~~~~~~~~~~~~~~~ ~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_OS_call__JJJJJJJ':
os.c:10540:22: error: too many arguments to function '(jlong (*)(void))arg0'; expected 0, have 6
10540 |         rc = (jlong)((jlong (*)())arg0)(arg1, arg2, arg3, arg4, arg5, arg6);
      |                     ~^~~~~~~~~~~~~~~~~~ ~~~~
os.c: In function 'Java_org_eclipse_swt_internal_gtk_OS_call__JJJJJJJJ':
os.c:10552:22: error: too many arguments to function '(jlong (*)(void))arg0'; expected 0, have 7
10552 |         rc = (jlong)((jlong (*)())arg0)(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
      |                     ~^~~~~~~~~~~~~~~~~~ ~~~~
make[1]: *** [make_linux.mak:143: os.o] Error 1
make[1]: Leaving directory '/build/source/library'
*** GTK3 Build failed, aborting further actions..
make: *** [makefile:16: gtk3] Error 2

```
