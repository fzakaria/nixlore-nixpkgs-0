From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Mon, 02 Mar 2026 18:44:03 +0000
Message-ID: <495669.c3986193939@nixpkgs.nixlore.dev>
In-Reply-To: <495669@nixpkgs.nixlore.dev>
References: <495669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495669#issuecomment-3986193939
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors with `--cores 1`:

```
openat-die.c:38:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
   37 |   error (exit_failure, errnum,
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   38 |          _("unable to record current working directory"));
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:442:44: note: expanded from macro '__gl_error_call'
  442 |      ? __gl_error_call1 (function, status, __VA_ARGS__)         \
      |        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^~~~~~~~~~~
openat-die.c:38:10: note: treat the string as an argument to avoid this
   38 |          _("unable to record current working directory"));
      |          ^
      |          "%s", 
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:442:44: note: expanded from macro '__gl_error_call'
  442 |      ? __gl_error_call1 (function, status, __VA_ARGS__)         \
      |                                            ^
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
openat-die.c:38:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
   37 |   error (exit_failure, errnum,
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   38 |          _("unable to record current working directory"));
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:446:51: note: expanded from macro '__gl_error_call'
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^~~~~~~~~~~
openat-die.c:38:10: note: treat the string as an argument to avoid this
   38 |          _("unable to record current working directory"));
      |          ^
      |          "%s", 
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro '__gl_error_call'
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
openat-die.c:57:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
   56 |   error (exit_failure, errnum,
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   57 |          _("failed to return to initial working directory"));
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:442:44: note: expanded from macro '__gl_error_call'
  442 |      ? __gl_error_call1 (function, status, __VA_ARGS__)         \
      |        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^~~~~~~~~~~
openat-die.c:57:10: note: treat the string as an argument to avoid this
   57 |          _("failed to return to initial working directory"));
      |          ^
      |          "%s", 
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:442:44: note: expanded from macro '__gl_error_call'
  442 |      ? __gl_error_call1 (function, status, __VA_ARGS__)         \
      |                                            ^
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
openat-die.c:57:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
   56 |   error (exit_failure, errnum,
      |   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   57 |          _("failed to return to initial working directory"));
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:446:51: note: expanded from macro '__gl_error_call'
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^~~~~~~~~~~
openat-die.c:57:10: note: treat the string as an argument to avoid this
   57 |          _("failed to return to initial working directory"));
      |          ^
      |          "%s", 
openat-die.c:31:18: note: expanded from macro '_'
   31 | #define _(msgid) dgettext (GNULIB_TEXT_DOMAIN, msgid)
      |                  ^
./gettext.h:127:39: note: expanded from macro 'dgettext'
  127 | #  define dgettext(Domainname, Msgid) ((void) (Domainname), gettext (Msgid))
      |                                       ^
./error.h:506:39: note: expanded from macro 'error'
  506 |       __gl_error_call (error, status, __VA_ARGS__)
      |                                       ^
./error.h:446:51: note: expanded from macro '__gl_error_call'
  446 |          __gl_error_call1 (function, __errstatus, __VA_ARGS__); \
      |                                                   ^
./error.h:431:26: note: expanded from macro '__gl_error_call1'
  431 |     ((function) (status, __VA_ARGS__), \
      |                          ^
4 errors generated.
make[3]: *** [Makefile:5733: libgnu_la-openat-die.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
  GEN      liboctave/operators/mx-ui16-fnda.h
  GEN      liboctave/operators/mx-fnda-i32.h
  GEN      liboctave/operators/mx-i32-fnda.h
make[3]: Leaving directory '/nix/var/nix/builds/nix-39148-2003162735/octave-11.1.0/libgnu'
make[2]: *** [Makefile:6925: all-recursive] Error 1
make[2]: Leaving directory '/nix/var/nix/builds/nix-39148-2003162735/octave-11.1.0/libgnu'
make[1]: *** [Makefile:4078: all] Error 2
make[1]: Leaving directory '/nix/var/nix/builds/nix-39148-2003162735/octave-11.1.0/libgnu'
make: *** [Makefile:32037: libgnu/libgnu.la] Error 2
make: *** Waiting for unfinished jobs....
```
