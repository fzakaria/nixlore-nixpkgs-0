From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: termcap
Date: Mon, 12 Jan 2026 06:27:46 +0000
Message-ID: <479253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479253
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs#termcap`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318195100

### Relevant log output

```console
Running phase: buildPhase
build flags: -j2 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash AR=ar
gcc -c  -DPACKAGE_NAME=\"\" -DPACKAGE_TARNAME=\"\" -DPACKAGE_VERSION=\"\" -DPACKAGE_STRING=\"\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_STRING_H=1 -DHAVE_UNISTD_H=1 -DTERMCAP_FILE=\"/etc/termcap\" -I. -I. -g termcap.c
gcc -c  -DPACKAGE_NAME=\"\" -DPACKAGE_TARNAME=\"\" -DPACKAGE_VERSION=\"\" -DPACKAGE_STRING=\"\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\" -DHAVE_STDIO_H=1 -DHAVE_STDLIB_H=1 -DHAVE_STRING_H=1 -DHAVE_INTTYPES_H=1 -DHAVE_STDINT_H=1 -DHAVE_STRINGS_H=1 -DHAVE_SYS_STAT_H=1 -DHAVE_SYS_TYPES_H=1 -DHAVE_UNISTD_H=1 -DSTDC_HEADERS=1 -DHAVE_STRING_H=1 -DHAVE_UNISTD_H=1 -DTERMCAP_FILE=\"/etc/termcap\" -I. -I. -g tparam.c
tparam.c: In function 'xmalloc':
tparam.c:57:1: warning: old-style function definition [-Wold-style-definition]
   57 | xmalloc (size)
      | ^~~~~~~
tparam.c: In function 'xrealloc':
tparam.c:68:1: warning: old-style function definition [-Wold-style-definition]
   68 | xrealloc (ptr, size)
      | ^~~~~~~~
tparam.c: In function 'tparam':
tparam.c:96:1: warning: old-style function definition [-Wold-style-definition]
   96 | tparam (string, outstring, len, arg0, arg1, arg2, arg3)
      | ^~~~~~
tparam.c:108:10: error: too many arguments to function 'tparam1'; expected 0, have 6
  108 |   return tparam1 (string, outstring, len, NULL, NULL, arg);
      |          ^~~~~~~  ~~~~~~
tparam.c:92:14: note: declared here
   92 | static char *tparam1 ();
      |              ^~~~~~~
tparam.c: In function 'tgoto':
tparam.c:117:1: warning: old-style function definition [-Wold-style-definition]
  117 | tgoto (cm, hpos, vpos)
      | ^~~~~
tparam.c:126:10: error: too many arguments to function 'tparam1'; expected 0, have 6
  126 |   return tparam1 (cm, tgoto_buf, 50, UP, BC, args);
      |          ^~~~~~~  ~~
tparam.c:92:14: note: declared here
   92 | static char *tparam1 ();
      |              ^~~~~~~
tparam.c: In function 'tparam1':
tparam.c:130:1: warning: old-style function definition [-Wold-style-definition]
  130 | tparam1 (string, outstring, len, up, left, argp)
      | ^~~~~~~
make: *** [Makefile:72: tparam.o] Error 1
make: *** Waiting for unfinished jobs....
termcap.c: In function 'xmalloc':
termcap.c:100:1: warning: old-style function definition [-Wold-style-definition]
  100 | xmalloc (size)
      | ^~~~~~~
termcap.c: In function 'xrealloc':
termcap.c:111:1: warning: old-style function definition [-Wold-style-definition]
  111 | xrealloc (ptr, size)
      | ^~~~~~~~
termcap.c: In function 'find_capability':
termcap.c:136:1: warning: old-style function definition [-Wold-style-definition]
  136 | find_capability (bp, cap)
      | ^~~~~~~~~~~~~~~
termcap.c: In function 'tgetnum':
termcap.c:148:1: warning: old-style function definition [-Wold-style-definition]
  148 | tgetnum (cap)
      | ^~~~~~~
termcap.c: In function 'tgetflag':
termcap.c:158:1: warning: old-style function definition [-Wold-style-definition]
  158 | tgetflag (cap)
      | ^~~~~~~~
termcap.c: In function 'tgetstr':
termcap.c:171:1: warning: old-style function definition [-Wold-style-definition]
  171 | tgetstr (cap, area)
      | ^~~~~~~
termcap.c:178:10: error: too many arguments to function 'tgetst1'; expected 0, have 2
  178 |   return tgetst1 (ptr, area);
      |          ^~~~~~~  ~~~
termcap.c:129:14: note: declared here
  129 | static char *tgetst1 ();
      |              ^~~~~~~
termcap.c: In function 'tgetst1':
termcap.c:211:1: warning: old-style function definition [-Wold-style-definition]
  211 | tgetst1 (ptr, area)
      | ^~~~~~~
termcap.c: In function 'tputs':
termcap.c:317:1: warning: old-style function definition [-Wold-style-definition]
  317 | tputs (str, nlines, outfun)
      | ^~~~~
termcap.c:358:6: error: too many arguments to function 'outfun'; expected 0, have 1
  358 |     (*outfun) (*str++);
      |     ~^~~~~~~~  ~~~~~~
termcap.c:376:6: error: too many arguments to function 'outfun'; expected 0, have 1
  376 |     (*outfun) (PC);
      |     ~^~~~~~~~  ~~
termcap.c: In function 'tgetent':
termcap.c:449:1: warning: old-style function definition [-Wold-style-definition]
  449 | tgetent (bp, name)
      | ^~~~~~~
termcap.c:505:18: error: too many arguments to function 'tgetst1'; expected 0, have 2
  505 |       indirect = tgetst1 (find_capability (termcap_name, "tc"), (char **) 0);
      |                  ^~~~~~~  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
termcap.c:211:1: note: declared here
  211 | tgetst1 (ptr, area)
      | ^~~~~~~
termcap.c:556:11: error: too many arguments to function 'scan_file'; expected 0, have 3
  556 |       if (scan_file (term, fd, &buf) == 0)
      |           ^~~~~~~~~  ~~~~
termcap.c:392:12: note: declared here
  392 | static int scan_file ();
      |            ^~~~~~~~~
termcap.c:593:14: error: too many arguments to function 'tgetst1'; expected 0, have 2
  593 |       term = tgetst1 (tc_search_point, (char **) 0);
      |              ^~~~~~~  ~~~~~~~~~~~~~~~
termcap.c:211:1: note: declared here
  211 | tgetst1 (ptr, area)
      | ^~~~~~~
termcap.c: In function 'scan_file':
termcap.c:614:1: warning: old-style function definition [-Wold-style-definition]
  614 | scan_file (str, fd, bufp)
      | ^~~~~~~~~
termcap.c:636:17: error: too many arguments to function 'gobble_line'; expected 0, have 3
  636 |           end = gobble_line (fd, bufp, end);
      |                 ^~~~~~~~~~~  ~~
termcap.c:393:14: note: declared here
  393 | static char *gobble_line ();
      |              ^~~~~~~~~~~
termcap.c:641:14: error: too many arguments to function 'name_match'; expected 0, have 2
  641 |           && name_match (bufp->ptr, str))
      |              ^~~~~~~~~~  ~~~~~~~~~
termcap.c:395:12: note: declared here
  395 | static int name_match ();
      |            ^~~~~~~~~~
termcap.c: In function 'name_match':
termcap.c:654:1: warning: old-style function definition [-Wold-style-definition]
  654 | name_match (line, name)
      | ^~~~~~~~~~
termcap.c:659:8: error: too many arguments to function 'compare_contin'; expected 0, have 2
  659 |   if (!compare_contin (line, name))
      |        ^~~~~~~~~~~~~~  ~~~~
termcap.c:394:12: note: declared here
  394 | static int compare_contin ();
      |            ^~~~~~~~~~~~~~
termcap.c:663:25: error: too many arguments to function 'compare_contin'; expected 0, have 2
  663 |     if (*tem == '|' && !compare_contin (tem + 1, name))
      |                         ^~~~~~~~~~~~~~  ~~~~~~~
termcap.c:394:12: note: declared here
  394 | static int compare_contin ();
      |            ^~~~~~~~~~~~~~
termcap.c: In function 'compare_contin':
termcap.c:670:1: warning: old-style function definition [-Wold-style-definition]
  670 | compare_contin (str1, str2)
      | ^~~~~~~~~~~~~~
termcap.c: In function 'gobble_line':
termcap.c:711:1: warning: old-style function definition [-Wold-style-definition]
  711 | gobble_line (fd, bufp, append_end)
      | ^~~~~~~~~~~
termcap.c: In function 'memory_out':
termcap.c:95:3: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
   95 |   write (2, "virtual memory exhausted\n", 25);
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:72: termcap.o] Error 1
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@wegank 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479253
