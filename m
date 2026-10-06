From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrupdate: 1.2.0 -> 1.3.0
Date: Tue, 06 Oct 2026 11:54:31 +0000
Message-ID: <570627.c6015681022@nixpkgs.nixlore.dev>
In-Reply-To: <570627@nixpkgs.nixlore.dev>
References: <570627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570627#issuecomment-6015681022
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @ravenjoad for the `octavePackages.` failures. Would it be OK to mark them as broken? I couldn't find upstream any commit that trivially fixes them? (I'm also a bit lazy to deal with Mercurial).

`octavePackages.general`
```
In file included from mark_for_deletion.cc:23:
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/file-io.h:29:2: warning: #warning "file-io.h was deprecated in Octave 8 and will be removed in a future version." [-Wcpp]
   29 | #warning "file-io.h was deprecated in Octave 8 and will be removed in a future version."
      |  ^~~~~~~
mark_for_deletion.cc: In function 'octave_value_list Fmark_for_deletion(octave::interpreter&, const octave_value_list&, int)':
mark_for_deletion.cc:54:7: error: 'mark_for_deletion' was not declared in this scope; did you mean 'Gmark_for_deletion'?
   54 |       mark_for_deletion( args(i).string_value() );
      |       ^~~~~~~~~~~~~~~~~
      |       Gmark_for_deletion
packfields.cc: In function 'octave_value_list Fpackfields(octave::interpreter&, const octave_value_list&, int)':
packfields.cc:63:10: error: invalid use of incomplete type 'class octave::interpreter'
   63 |        = interp.require_current_scope ("packfields");
      |          ^~~~~~
In file included from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ov.h:71,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ovl.h:38,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ov-fcn.h:37,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ov-builtin.h:35,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/defun-int.h:33,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/defun-dld.h:35,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct.h:36,
                 from packfields.cc:17:
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct-stream.h:53:7: note: forward declaration of 'class octave::interpreter'
   53 | class interpreter;
      |       ^~~~~~~~~~~
In file included from packfields.cc:20:
config.h:22:34: error: 'valid_identifier' was not declared in this scope; did you mean 'octave::valid_identifier'?
   22 | #define OCTAVE__VALID_IDENTIFIER valid_identifier
      |                                  ^~~~~~~~~~~~~~~~
packfields.cc:75:13: note: in expansion of macro 'OCTAVE__VALID_IDENTIFIER'
   75 |       if (! OCTAVE__VALID_IDENTIFIER (struct_name))
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct.h:42:
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/utils.h:47:27: note: 'octave::valid_identifier' declared here
   47 | extern OCTINTERP_API bool valid_identifier (const std::string& s);
      |                           ^~~~~~~~~~~~~~~~
config.h:22:34: error: 'valid_identifier' was not declared in this scope; did you mean 'octave::valid_identifier'?
   22 | #define OCTAVE__VALID_IDENTIFIER valid_identifier
      |                                  ^~~~~~~~~~~~~~~~
packfields.cc:91:15: note: in expansion of macro 'OCTAVE__VALID_IDENTIFIER'
   91 |           if (OCTAVE__VALID_IDENTIFIER (fld_name))
      |               ^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/utils.h:47:27: note: 'octave::valid_identifier' declared here
   47 | extern OCTINTERP_API bool valid_identifier (const std::string& s);
      |                           ^~~~~~~~~~~~~~~~
packfields.cc:99:49: error: 'octave::symbol_table::scope' {aka 'class octave::symbol_scope'} has no member named 'varval'
   99 |               octave_value fld_val = curr_scope.varval (fld_name);
      |                                                 ^~~~~~
packfields.cc:123:44: error: 'octave::symbol_table::scope' {aka 'class octave::symbol_scope'} has no member named 'varval'
  123 |       octave_value struct_val = curr_scope.varval (struct_name);
      |                                            ^~~~~~
config.h:25:18: error: 'class octave_value' has no member named 'is_map'
   25 | #define OV_ISMAP is_map
      |                  ^~~~~~
packfields.cc:130:50: note: in expansion of macro 'OV_ISMAP'
  130 |       if (struct_val.is_defined () && struct_val.OV_ISMAP ())
      |                                                  ^~~~~~~~
packfields.cc:142:18: error: 'octave::symbol_table::scope' {aka 'class octave::symbol_scope'} has no member named 'assign'
  142 |       curr_scope.assign (struct_name, struct_val);
      |                  ^~~~~~
unpackfields.cc: In function 'octave_value_list Funpackfields(octave::interpreter&, const octave_value_list&, int)':
unpackfields.cc:69:10: error: invalid use of incomplete type 'class octave::interpreter'
   69 |        = interp.require_current_scope ("unpackfields");
      |          ^~~~~~
In file included from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ov.h:71,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ovl.h:38,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ov-fcn.h:37,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/ov-builtin.h:35,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/defun-int.h:33,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/defun-dld.h:35,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct.h:36,
                 from unpackfields.cc:17:
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct-stream.h:53:7: note: forward declaration of 'class octave::interpreter'
   53 | class interpreter;
      |       ^~~~~~~~~~~
In file included from unpackfields.cc:20:
config.h:22:34: error: 'valid_identifier' was not declared in this scope; did you mean 'octave::valid_identifier'?
   22 | #define OCTAVE__VALID_IDENTIFIER valid_identifier
      |                                  ^~~~~~~~~~~~~~~~
unpackfields.cc:81:13: note: in expansion of macro 'OCTAVE__VALID_IDENTIFIER'
   81 |       if (! OCTAVE__VALID_IDENTIFIER (struct_name))
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct.h:42:
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/utils.h:47:27: note: 'octave::valid_identifier' declared here
   47 | extern OCTINTERP_API bool valid_identifier (const std::string& s);
      |                           ^~~~~~~~~~~~~~~~
config.h:22:34: error: 'valid_identifier' was not declared in this scope; did you mean 'octave::valid_identifier'?
   22 | #define OCTAVE__VALID_IDENTIFIER valid_identifier
      |                                  ^~~~~~~~~~~~~~~~
unpackfields.cc:98:15: note: in expansion of macro 'OCTAVE__VALID_IDENTIFIER'
   98 |           if (OCTAVE__VALID_IDENTIFIER (fld_name))
      |               ^~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/utils.h:47:27: note: 'octave::valid_identifier' declared here
   47 | extern OCTINTERP_API bool valid_identifier (const std::string& s);
      |                           ^~~~~~~~~~~~~~~~
unpackfields.cc:112:44: error: 'octave::symbol_table::scope' {aka 'class octave::symbol_scope'} has no member named 'varval'
  112 |       octave_value struct_val = curr_scope.varval (struct_name);
      |                                            ^~~~~~
config.h:25:18: error: 'class octave_value' has no member named 'is_map'
   25 | #define OV_ISMAP is_map
      |                  ^~~~~~
unpackfields.cc:117:22: note: in expansion of macro 'OV_ISMAP'
  117 |       if (struct_val.OV_ISMAP ())
      |                      ^~~~~~~~
unpackfields.cc:133:32: error: 'octave::symbol_table::scope' {aka 'class octave::symbol_scope'} has no member named 'assign'
  133 |                     curr_scope.assign (fld_names(i), map.contents (iter));
      |                                ^~~~~~
unpackfields.cc:166:28: error: 'octave::symbol_table::scope' {aka 'class octave::symbol_scope'} has no member named 'assign'
  166 |                 curr_scope.assign (fld_names(i), val);
      |                            ^~~~~~
make: *** [Makefile:33: mark_for_deletion.oct] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:33: packfields.oct] Error 1
make: *** [Makefile:33: unpackfields.oct] Error 1
make: Entering directory '/nix/store/kjhzr2w67p01dzysm00scbyxnhzmlli2-octave-11.3.0-general-2.1.4/general-2.1.4/src'
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 SHA1.cc -g -O2 -DHAVE_CONFIG_H -I/nix/store/lkr72s7b6jxzwj4azqa1bap37k2v8ccn-nettle-3.10.2-dev/include   -L/nix/store/jp6w9riaqyh7871qjgmdxvc73q6j8ymn-nettle-3.10.2/lib -lnettle
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 mark_for_deletion.cc -g -O2 -DHAVE_CONFIG_H  
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 packfields.cc -g -O2 -DHAVE_CONFIG_H  
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 unpackfields.cc -g -O2 -DHAVE_CONFIG_H  
Extracting tests from SHA1.cc ...
Extracting tests from mark_for_deletion.cc ...
Extracting tests from packfields.cc ...
Extracting tests from unpackfields.cc ...
make: Leaving directory '/nix/store/kjhzr2w67p01dzysm00scbyxnhzmlli2-octave-11.3.0-general-2.1.4/general-2.1.4/src'

error: pkg: error running 'make' for the general package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7
```
`octavePackages.strings`
```
Running phase: buildPhase
In file included from pcregexp.cc:36:
pcregexp.cc: In function 'octave_value_list Fpcregexp(const octave_value_list&, int)':
config.h:43:32: error: 'unwind_protect' was not declared in this scope; did you mean 'octave::unwind_protect'?
   43 | #define OCTAVE__UNWIND_PROTECT unwind_protect
      |                                ^~~~~~~~~~~~~~
pcregexp.cc:88:5: note: in expansion of macro 'OCTAVE__UNWIND_PROTECT'
   88 |     OCTAVE__UNWIND_PROTECT cleanup;
      |     ^~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/error.h:35,
                 from /nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/oct.h:37,
                 from pcregexp.cc:24:
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/include/octave-11.3.0/octave/../octave/unwind-prot.h:40:18: note: 'octave::unwind_protect' declared here
   40 | class OCTAVE_API unwind_protect : public action_container
      |                  ^~~~~~~~~~~~~~
pcregexp.cc:89:5: error: 'cleanup' was not declared in this scope
   89 |     cleanup.add_fcn (pcre2_match_data_free, match_data);
      |     ^~~~~~~
make: *** [Makefile:36: pcregexp.oct] Error 1
make: Entering directory '/nix/store/ghq79h6sx5xqnnrddp6qwzr2bryirsjp-octave-11.3.0-strings-1.3.1/strings-1.3.1/src'
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -o pcregexp.oct pcregexp.cc -I/nix/store/ly7344dfzabfjwi9sjm0b55hpvjnd683-pcre2-10.48-dev/include -DUSE_PCRE2 -L/nix/store/7v8b5idfzwfl06hx6n0cvd5ikd5p0sbg-pcre2-10.48/lib -lpcre2-8
Extracting tests from pcregexp.cc ...
make: Leaving directory '/nix/store/ghq79h6sx5xqnnrddp6qwzr2bryirsjp-octave-11.3.0-strings-1.3.1/strings-1.3.1/src'

error: pkg: error running 'make' for the strings package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7
```
`octavePackages.communications`
```
Running phase: buildPhase
In file included from config.h:134,
                 from genqamdemod.cc:18:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from galoisfield.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:47: genqamdemod.oct] Error 1
make: *** Waiting for unfinished jobs....
make: *** [Makefile:44: galoisfield.o] Error 1
In file included from config.h:134,
                 from op-s-gm.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from op-m-gm.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from ov-galois.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from gf.cc:32:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
In file included from config.h:134,
                 from galois.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from op-gm-gm.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
compilation terminated.
In file included from config.h:134,
                 from op-gm-s.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from isprimitive.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from primpoly.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:44: op-s-gm.o] Error 1
In file included from config.h:134,
                 from op-gm-m.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:44: op-gm-s.o] Error 1
make: *** [Makefile:44: galois.o] Error 1
make: *** [Makefile:44: gf.o] Error 1
make: *** [Makefile:44: ov-galois.o] Error 1
make: *** [Makefile:47: isprimitive.oct] Error 1
make: *** [Makefile:44: op-gm-gm.o] Error 1
make: *** [Makefile:44: op-m-gm.o] Error 1
make: *** [Makefile:47: primpoly.oct] Error 1
make: *** [Makefile:44: op-gm-m.o] Error 1
In file included from config.h:134,
                 from syndtable.cc:22:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:47: syndtable.oct] Error 1
In file included from config.h:134,
                 from cyclgen.cc:26:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:47: cyclgen.oct] Error 1
In file included from config.h:134,
                 from galois.h:26,
                 from galois-def.cc:21:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from __errcore__.cc:24:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from config.h:134,
                 from cyclpoly.cc:27:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:44: galois-def.o] Error 1
make: *** [Makefile:47: __errcore__.oct] Error 1
In file included from config.h:134,
                 from __gfweight__.cc:24:
oct-alt-includes.h:2:10: fatal error: octave/gripes.h: No such file or directory
    2 | #include <octave/gripes.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:47: cyclpoly.oct] Error 1
make: *** [Makefile:47: __gfweight__.oct] Error 1
make: Entering directory '/nix/store/smi34myhha9l36k2kgk7gv05qrw03xhl-octave-11.3.0-communications-1.2.7/communications-1.2.7/src'
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H __errcore__.cc -o __errcore__.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H __gfweight__.cc -o __gfweight__.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H cyclgen.cc -o cyclgen.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H cyclpoly.cc -o cyclpoly.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H genqamdemod.cc -o genqamdemod.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c galois-def.cc -o galois-def.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c galois.cc -o galois.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c galoisfield.cc -o galoisfield.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c gf.cc -o gf.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c op-gm-gm.cc -o op-gm-gm.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c op-gm-m.cc -o op-gm-m.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c op-gm-s.cc -o op-gm-s.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c op-m-gm.cc -o op-m-gm.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H -c op-s-gm.cc -o op-s-gm.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H  -c ov-galois.cc -o ov-galois.o
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H isprimitive.cc -o isprimitive.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H primpoly.cc -o primpoly.oct
/nix/store/936ymmzqzfiqqi6d8vwvi30wl3dwkbj9-octave-11.3.0/bin/mkoctfile-11.3.0 -DGALOIS_DISP_PRIVATES -DHAVE_CONFIG_H syndtable.cc -o syndtable.oct
make: Leaving directory '/nix/store/smi34myhha9l36k2kgk7gv05qrw03xhl-octave-11.3.0-communications-1.2.7/communications-1.2.7/src'

error: pkg: error running 'make' for the communications package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7
```
