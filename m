From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm-gps-map: 1.2.0 -> unstable-2025-04-17
Date: Sun, 10 Aug 2025 18:32:12 +0000
Message-ID: <432585.c3172816924@nixpkgs.nixlore.dev>
In-Reply-To: <432585@nixpkgs.nixlore.dev>
References: <432585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432585#issuecomment-3172816924
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is a bit of a mess, the last release was in 2021, but later libsoup-3 was added in 2023 (still without a release). 

To complicate things further, the tarball release had run the `autogen.sh` script in advance, which is likely why previously we were fetching a tarball instead of using `fetchFromGitHub`. Without having run this advance, not only do we need to extend the install steps to run it, we also need to add nescesarry dependencies to do so.

To make it worse, the script seems to require git functionality, meaning we may have to patch this to get it working...

```
error: builder for '/nix/store/2bm2rnhf5sik72y04cvsbpgrv2bzfl66-osm-gps-map-unstable-2025-04-17.drv' failed with exit code 1;
       last 25 log lines:
       > m4/ltoptions.m4:148: AC_LIBTOOL_WIN32_DLL is expanded from...
       > configure.ac:19: the top level
       > configure.ac:19: warning: AC_LIBTOOL_WIN32_DLL: Remove this warning and the call to _LT_SET_OPTION when you
       > configure.ac:19: put the 'win32-dll' option into LT_INIT's first parameter.
       > ./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
       > m4/ltoptions.m4:148: AC_LIBTOOL_WIN32_DLL is expanded from...
       > configure.ac:19: the top level
       > configure.ac:20: warning: The macro 'AM_PROG_LIBTOOL' is obsolete.
       > configure.ac:20: You should run autoupdate.
       > m4/libtool.m4:101: AM_PROG_LIBTOOL is expanded from...
       > configure.ac:20: the top level
       > configure.ac:63: warning: AC_OUTPUT should be used without arguments.
       > configure.ac:63: You should run autoupdate.
       > autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoheader --force
       > autoreconf: running: automake --add-missing --copy --force-missing
       > configure.ac:17: installing './compile'
       > configure.ac:19: installing './config.guess'
       > configure.ac:19: installing './config.sub'
       > configure.ac:9: installing './install-sh'
       > configure.ac:9: installing './missing'
       > examples/Makefile.am: installing './depcomp'
       > autoreconf: './install-sh' is updated
       > autoreconf: Leaving directory '.'
       > ./configure: line 2625: syntax error near unexpected token `git-directory'
       > ./configure: line 2625: `AX_IS_RELEASE(git-directory)'
       For full logs, run 'nix log /nix/store/2bm2rnhf5sik72y04cvsbpgrv2bzfl66-osm-gps-map-unstable-2025-04-17.drv'.
```

I've hit the point where I'm questioning if taking maintainership of that project would be an easier solution, and I'm not even a gnome user.
