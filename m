From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpm: split dev, info & man outputs
Date: Mon, 26 Jan 2026 10:24:05 +0000
Message-ID: <482686.c3798862844@nixpkgs.nixlore.dev>
In-Reply-To: <482686@nixpkgs.nixlore.dev>
References: <482686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482686#issuecomment-3798862844
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran:

```sh
nix build --keep-going -Lf. emacs elinks fbterm fte jed jupp lnav mc qodem fbc
```

Which includes all direct dependencies of `gpm` (according to `git grep 'gpm$'`). `jupp` failed during the `buildPhase` with:

```
       > cmd.c:493:13: error: passing argument 4 of 'wmkpw' from incompatible pointer type [-Wincompatible-pointer-types]
       >   493 |             do_helpcard, NULL, NULL, utypebw, NULL, NULL, locale_map)) {
       >       |             ^~~~~~~~~~~
       >       |             |
       >       |             int (*)(BASE *, unsigned char *, void *, int *) {aka int (*)(struct base *, unsigned char *, void *, int *)}
       > pw.h:19:70: note: expected 'int (*)(void)' but argument is of type 'int (*)(BASE *, unsigned char *, void *, int *)' {aka 'int (*)(struct base *, unsigned char *, void *, int *)'}
       >    19 | BW *wmkpw(W *w, const unsigned char *prompt, B **history, jpoly_int *func, const unsigned char *huh, jpoly_int *abrt, jpoly_int *tab, void *object, int *notify, union charmap *map);
       >       |                                                           ~~~~~~~~~~~^~~~
       > cmd.c:468:12: note: 'do_helpcard' declared here
       >   468 | static int do_helpcard(BASE *base, unsigned char *s, void *object, int *notify)
       >       |            ^~~~~~~~~~~
       > cmd.c:493:38: error: passing argument 7 of 'wmkpw' from incompatible pointer type [-Wincompatible-pointer-types]
       >   493 |             do_helpcard, NULL, NULL, utypebw, NULL, NULL, locale_map)) {
       >       |                                      ^~~~~~~
       >       |                                      |
       >       |                                      int (*)(jobject,  int)
       > pw.h:19:130: note: expected 'int (*)(void)' but argument is of type 'int (*)(jobject,  int)'
       >    19 | BW *wmkpw(W *w, const unsigned char *prompt, B **history, jpoly_int *func, const unsigned char *huh, jpoly_int *abrt, jpoly_int *tab, void *object, int *notify, union charmap *map);
       >       |                                                                                                                       ~~~~~~~~~~~^~~
       > uedit.h:54:5: note: 'utypebw' declared here
       >    54 | int utypebw(jobject, int k);
       >       |     ^~~~~~~
       > make[1]: *** [Makefile:495: cmd.o] Error 1
       > make[1]: Leaving directory '/build/jupp'
       > make: *** [Makefile:307: all] Error 2
```

Just like how it fails on Hydra:

https://cache.nixos.org/log/d9ldblhjfxhj3nhxbqxanyn7ps6d6nl7-jupp-41.drv

Hence I'm merging.
