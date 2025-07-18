From: "xllvrr" <xllvrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?redshift-1.12_failed_with_exit_code_1_after_=E2=8F=B1_10s_in_co?= =?utf-8?q?nfigurePhase?=
Date: Fri, 18 Jul 2025 10:59:46 +0000
Message-ID: <426342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426342
X-GitHub-Login: xllvrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there is an error with the redshift package where some autoconf macros are obsolete. The AC_HELP_STRING one in particular occurs about 4 times. Tried to run the autoupdate command but it's not available to path so not quite sure what to do. (Also tried removing redshift config from configuration.nix but it doesn't seem to take hold)

```
error: builder for '/nix/store/3qsci70phw1hn446whflkm62g3fnmmil-redshift-1.12.drv' failed with exit code 1;
      Running phase: unpackPhase
      @nix { "action": "setPhase", "phase": "unpackPhase" }
      unpacking source archive /nix/store/dpx45gfjiqayfgx0qzld94acaid3n1rc-source
      source root is source
      Running phase: patchPhase
      @nix { "action": "setPhase", "phase": "patchPhase" }
      applying patch /nix/store/bwsmlqhwwc4pag6raa759n2b01xr9bz7-575.patch
      patching file bootstrap
      patching file configure.ac
      Running phase: updateAutotoolsGnuConfigScriptsPhase
      @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
      Running phase: configurePhase
      @nix { "action": "setPhase", "phase": "configurePhase" }
      aclocal: warning: couldn't open directory 'm4': No such file or directory
      libtoolize: putting auxiliary files in '.'.
      libtoolize: copying file './ltmain.sh'
      libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
      libtoolize: copying file 'm4/libtool.m4'
      libtoolize: copying file 'm4/ltoptions.m4'
      libtoolize: copying file 'm4/ltsugar.m4'
      libtoolize: copying file 'm4/ltversion.m4'
      libtoolize: copying file 'm4/lt~obsolete.m4'
      configure.ac:14: warning: The macro 'AC_PROG_CC_C99' is obsolete.
      configure.ac:14: You should run autoupdate.
      ./lib/autoconf/c.m4:1662: AC_PROG_CC_C99 is expanded from...
      configure.ac:14: the top level
      configure.ac:15: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
      configure.ac:15: You should run autoupdate.
      m4/libtool.m4:100: AC_PROG_LIBTOOL is expanded from...
      configure.ac:15: the top level
      configure.ac:19: warning: The macro 'AC_PROG_INTLTOOL' is obsolete.
      configure.ac:19: You should run autoupdate.
      m4/intltool.m4:209: AC_PROG_INTLTOOL is expanded from...
      configure.ac:19: the top level
      configure.ac:19: warning: AM_NLS is m4_require'd but not m4_defun'd
      m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
      m4/intltool.m4:209: AC_PROG_INTLTOOL is expanded from...
      configure.ac:19: the top level
       > configure.ac:227: the top level
       > configure.ac:251: warning: The macro 'AC_HELP_STRING' is obsolete.
       > configure.ac:251: You should run autoupdate.
       > ./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
       > ./lib/autoconf/general.m4:1534: AC_ARG_ENABLE is expanded from...
       > configure.ac:251: the top level
       > configure:14086: error: possibly undefined macro: AM_NLS
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426342
