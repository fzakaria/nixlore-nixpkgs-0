From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] treewide: move NIX_LDFLAGS into env for structuredAttrs (p-s)
Date: Tue, 03 Feb 2026 11:23:34 +0000
Message-ID: <486066.c3840734982@nixpkgs.nixlore.dev>
In-Reply-To: <486066@nixpkgs.nixlore.dev>
References: <486066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486066#issuecomment-3840734982
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486066`
Commit: `1657ac59f166b86cb07bfc3b0397a6a719b1578b`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- siege
- sylpheed

  :white_check_mark: 23 packages built:

- almanah
- appvm
- bogofilter
- evolution
- evolution-ews
- evolution.man
- evolutionWithPlugins
- field-monitor
- gnome-boxes
- gnome-connections
- pax
- phodav
- phodav.dev
- phodav.lib
- quickemu
- remmina
- rox-filer
- spice-gtk
- spice-gtk.dev
- spice-gtk.devdoc
- spice-gtk.man
- virt-manager
- virt-viewer

---

Error logs: `aarch64-linux`

siege
<pre>make[3]: Leaving directory &#x27;/build/siege-4.1.7/include/joedog&#x27;
make[3]: Entering directory &#x27;/build/siege-4.1.7/include&#x27;
make[3]: Leaving directory &#x27;/build/siege-4.1.7/include&#x27;
make[2]: Leaving directory &#x27;/build/siege-4.1.7/include&#x27;
make[1]: Leaving directory &#x27;/build/siege-4.1.7/include&#x27;
Making all in src
make[1]: Entering directory &#x27;/build/siege-4.1.7/src&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include   -I/nix/store/w349a746n79ms8xdzglvzv5i8hhxdn6l-zlib-1.3.1-dev/include/zlib -I/nix/store/w349a746n79ms8xdzglvzv5i8hhxdn6l-zlib-1.3.1-dev/include -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include/openssl -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include  -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include/openssl -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include -I/nix/store/w349a746n79ms8xdzglvzv5i8hhxdn6l-zlib-1.3.1-dev/include/zlib -I/nix/store/w349a746n79ms8xdzglvzv5i8hhxdn6l-zlib-1.3.1-dev/include -D_REENTRANT -D_POSIX_PTHREAD_SEMANTICS -W -Wall -Wunused-value -DOPENSSL_NO_KRB5  -g -O2 -c -o array.o array.c
In file included from array.c:29:
./setup.h:99:5: error: conflicting types for &#x27;strcasecmp&#x27;; have &#x27;int(void)&#x27;
   99 | int strcasecmp();
      |     ^~~~~~~~~~
In file included from /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/string.h:462,
                 from array.c:25:
/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/strings.h:116:12: note: previous declaration of &#x27;strcasecmp&#x27; with type &#x27;int(const char *, const char *)&#x27;
  116 | extern int strcasecmp (const char *__s1, const char *__s2)
      |            ^~~~~~~~~~
make[1]: *** [Makefile:450: array.o] Error 1
make[1]: Leaving directory &#x27;/build/siege-4.1.7/src&#x27;
make: *** [Makefile:397: all-recursive] Error 1</pre>

sylpheed
<pre>mainwindow.c:2616:47: note: (near initialization for &#x27;forward_entries[1].callback&#x27;)
mainwindow.c:342:13: note: &#x27;reply_cb&#x27; declared here
  342 | static void reply_cb                    (MainWindow     *mainwin,
      |             ^~~~~~~~
mainwindow.c:2617:47: error: initialization of &#x27;void (*)(void)&#x27; from incompatible pointer type &#x27;void (*)(MainWindow *, guint,  GtkWidget *)&#x27; {aka &#x27;void (*)(struct _MainWindow *, unsigned int,  struct _GtkWidget *)&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 2617 |         {N_(&quot;/Redirec_t&quot;),              NULL, reply_cb, COMPOSE_REDIRECT, NULL}
      |                                               ^~~~~~~~
mainwindow.c:2617:47: note: (near initialization for &#x27;forward_entries[2].callback&#x27;)
mainwindow.c:342:13: note: &#x27;reply_cb&#x27; declared here
  342 | static void reply_cb                    (MainWindow     *mainwin,
      |             ^~~~~~~~
make[4]: *** [Makefile:897: mainwindow.o] Error 1
make[4]: Leaving directory &#x27;/build/sylpheed-3.7.0/src&#x27;
make[3]: *** [Makefile:953: all-recursive] Error 1
make[3]: Leaving directory &#x27;/build/sylpheed-3.7.0/src&#x27;
make[2]: *** [Makefile:659: all] Error 2
make[2]: Leaving directory &#x27;/build/sylpheed-3.7.0/src&#x27;
make[1]: *** [Makefile:531: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/sylpheed-3.7.0&#x27;
make: *** [Makefile:439: all] Error 2</pre>

---

The two failures are not regressions of this PR.
