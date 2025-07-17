From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkspell2: fix build with gettext 0.25
Date: Thu, 17 Jul 2025 15:42:27 +0000
Message-ID: <426076.c3084551442@nixpkgs.nixlore.dev>
In-Reply-To: <426076@nixpkgs.nixlore.dev>
References: <426076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426076#issuecomment-3084551442
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426076`
Commit: `d704af3de91580a93581fbda85400df10489087d`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- chatty
- pidginPackages.purple-matrix

  :x: 2 packages failed to build:

- pidginPackages.pidgin-indicator
- telepathy-haze

  :white_check_mark: 23 packages built:

- gtkspell2
- pidgin (pidginPackages.pidgin)
- pidginPackages.pidgin-carbons
- pidginPackages.pidgin-latex
- pidginPackages.pidgin-mra
- pidginPackages.pidgin-msn-pecan
- pidginPackages.pidgin-opensteamworks
- pidginPackages.pidgin-osd
- pidginPackages.pidgin-otr
- pidginPackages.pidgin-sipe
- pidginPackages.pidgin-skypeweb
- pidginPackages.pidgin-window-merge
- pidginPackages.pidgin-xmpp-receipts
- pidginPackages.purple-discord
- pidginPackages.purple-facebook
- pidginPackages.purple-googlechat
- pidginPackages.purple-hangouts
- pidginPackages.purple-lurch
- pidginPackages.purple-mm-sms
- pidginPackages.purple-plugin-pack
- pidginPackages.purple-slack
- pidginPackages.purple-vk-plugin
- pidginPackages.purple-xmpp-http-upload

---

Error logs: `x86_64-linux`

pidginPackages.pidgin-indicator
<pre>aclocal.m4:664: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:764: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:41: the top level
configure.ac:41: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
configure.ac:41: You should run autoupdate.
./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
aclocal.m4:448: GLIB_WITH_NLS is expanded from...
aclocal.m4:664: GLIB_GNU_GETTEXT is expanded from...
aclocal.m4:764: AM_GLIB_GNU_GETTEXT is expanded from...
configure.ac:41: the top level
configure.ac:47: warning: The macro 'AC_PROG_CC_STDC' is obsolete.
configure.ac:47: You should run autoupdate.
./lib/autoconf/c.m4:1669: AC_PROG_CC_STDC is expanded from...
configure.ac:47: the top level
configure.ac:112: warning: AC_OUTPUT should be used without arguments.
configure.ac:112: You should run autoupdate.
configure:13644: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

telepathy-haze
<pre>      |                           ^~~~~
media-backend.c: In function 'session_handler_iface_init':
media-backend.c:611:12: error: passing argument 2 of 'tp_svc_media_session_handler_implement_error' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  611 |     klass, haze_media_backend_##x)
      |            ^~~~~~~~~~~~~~~~~~~
      |            |
      |            void (*)(TpSvcMediaSessionHandler *, guint * (*)(), const gchar *, DBusGMethodInvocation *) {aka void (*)(struct _TpSvcMediaSessionHandler *, unsigned int * (*)(), const char *, struct _DBusGMethodInvocation *)}
media-backend.c:612:3: note: in expansion of macro 'IMPLEMENT'
  612 |   IMPLEMENT(error);
      |   ^~~~~~~~~
In file included from /nix/store/lyn33j59f3sipq0w8xs0g8sgprjcfzvv-telepathy-glib-0.24.2-dev/include/telepathy-1.0/telepathy-glib/svc-media-interfaces.h:8,
                 from media-backend.c:27:
/nix/store/lyn33j59f3sipq0w8xs0g8sgprjcfzvv-telepathy-glib-0.24.2-dev/include/telepathy-1.0/telepathy-glib/_gen/tp-svc-media-session-handler.h:28:130: note: expected 'tp_svc_media_session_handler_error_impl' {aka 'void (*)(struct _TpSvcMediaSessionHandler *, unsigned int,  const char *, struct _DBusGMethodInvocation *)'} but argument is of type 'void (*)(TpSvcMediaSessionHandler *, guint * (*)(), const gchar *, DBusGMethodInvocation *)' {aka 'void (*)(struct _TpSvcMediaSessionHandler *, unsigned int * (*)(), const char *, struct _DBusGMethodInvocation *)'}
   28 | void tp_svc_media_session_handler_implement_error (TpSvcMediaSessionHandlerClass *klass, tp_svc_media_session_handler_error_impl impl);
      |                                                                                          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
make[2]: *** [Makefile:573: media-backend.o] Error 1
make[2]: Leaving directory '/build/telepathy-haze-0.8.1/src'
make[1]: *** [Makefile:434: all-recursive] Error 1
make[1]: Leaving directory '/build/telepathy-haze-0.8.1'
make: *** [Makefile:365: all] Error 2</pre>
