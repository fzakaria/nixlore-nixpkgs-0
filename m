From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.pkgsBuildHost.ocaml-ng.ocamlPackages_{4_{09,10,11,12,13,14},5_{0,1,3}}.ocaml
Date: Sat, 14 Feb 2026 06:30:35 +0000
Message-ID: <490310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490310
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

unstable

### Steps to reproduce

This is relevant because static packages that have ocaml in their nativeBuildInputs will use (dynamic -> static) ocaml.

This currently doesn't affect most packages because a lot of them overwrite ocaml in `all-packages.nix` effectively breaking splicing (see https://github.com/NixOS/nixpkgs/issues/204303)
https://github.com/NixOS/nixpkgs/blob/fd14215e02dc09960a19856f053e0574792e0ad5/pkgs/top-level/all-packages.nix#L1724-L1726
https://github.com/NixOS/nixpkgs/blob/9a09eea96b44aa7e20c6a6926723659f3eb54c07/pkgs/top-level/all-packages.nix#L3440-L3442

This results in these packages using `pkgsHostHost.ocaml-ng.ocamlPackages_<version>.ocaml` which works for static, but probably breaks cross architecture compilation.

The only package i could find that is effectively broken on static because of this is `supermin`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
For Ocaml 4.* (4.9 as an example):

       > mkdir -p stdlib_man
       > ../boot/ocamlrun ./ocamldoc -man -d stdlib_man -nostdlib \
       > -hide Stdlib -lib Stdlib -I ../stdlib -I ../otherlibs/str -I ../otherlibs/unix -I ../otherlibs/dynlink -I ../otherlibs/systhreads -I ../parsing -I ../utils -I ../typing -I ../bytecomp -I ../driver -I ../file_formats -I ../lambda \
       > -pp "gawk -v ocamldoc=true -f ../stdlib/expand_module_aliases.awk" \
       > -t "OCaml library" -man-mini \
       > -text ../stdlib/ocaml_operators.mld -text ../manual/manual/library/compiler_libs.mld \
       > ../stdlib/pervasives.ml ../stdlib/spacetime.mli ../stdlib/arg.mli ../stdlib/array.mli ../stdlib/arrayLabels.mli ../stdlib/bigarray.mli ../stdlib/bool.mli ../stdlib/buffer.mli ../stdlib/bytes.mli ../stdlib/bytesLabels.mli ../stdlib/callback.mli ../stdlib/camlinternalFormat.mli ../stdlib/camlinternalFormatBasics.mli ../stdlib/camlinternalLazy.mli ../stdlib/camlinternalMod.mli ../stdlib/camlinternalOO.mli ../stdlib/char.mli ../stdlib/complex.mli ../stdlib/digest.mli ../stdlib/ephemeron.mli ../stdlib/filename.mli ../stdlib/float.mli ../stdlib/format.mli ../stdlib/fun.mli ../stdlib/gc.mli ../stdlib/genlex.mli ../stdlib/hashtbl.mli ../stdlib/int.mli ../stdlib/int32.mli ../stdlib/int64.mli ../stdlib/lazy.mli ../stdlib/lexing.mli ../stdlib/list.mli ../stdlib/listLabels.mli ../stdlib/map.mli ../stdlib/marshal.mli ../stdlib/moreLabels.mli ../stdlib/nativeint.mli ../stdlib/obj.mli ../stdlib/oo.mli ../stdlib/option.mli ../stdlib/parsing.mli ../stdlib/printexc.mli ../stdlib/printf.mli ../stdlib/queue.mli ../stdlib/random.mli ../stdlib/result.mli ../stdlib/scanf.mli ../stdlib/seq.mli ../stdlib/set.mli ../stdlib/stack.mli ../stdlib/stdLabels.mli ../stdlib/stdlib.mli ../stdlib/stream.mli ../stdlib/string.mli ../stdlib/stringLabels.mli ../stdlib/sys.mli ../stdlib/uchar.mli ../stdlib/unit.mli ../stdlib/weak.mli ../otherlibs/str/str.mli ../otherlibs/unix/unix.mli ../otherlibs/unix/unixLabels.mli ../otherlibs/systhreads/thread.mli ../otherlibs/systhreads/condition.mli ../otherlibs/systhreads/mutex.mli ../otherlibs/systhreads/event.mli ../otherlibs/systhreads/threadUnix.mli ../otherlibs/dynlink/dynlink.mli ../parsing/ast_helper.mli ../parsing/ast_invariants.mli ../parsing/ast_iterator.mli ../parsing/ast_mapper.mli ../parsing/asttypes.mli ../parsing/attr_helper.mli ../parsing/builtin_attributes.mli ../parsing/camlinternalMenhirLib.mli ../parsing/depend.mli ../parsing/docstrings.mli ../parsing/lexer.mli ../parsing/location.mli ../parsing/longident.mli ../parsing/parse.mli ../parsing/parser.mli ../parsing/parsetree.mli ../parsing/pprintast.mli ../parsing/printast.mli ../parsing/syntaxerr.mli ../utils/arg_helper.mli ../utils/build_path_prefix_map.mli ../utils/ccomp.mli ../utils/clflags.mli ../utils/config.mli ../utils/consistbl.mli ../utils/identifiable.mli ../utils/int_replace_polymorphic_compare.mli ../utils/load_path.mli ../utils/misc.mli ../utils/numbers.mli ../utils/profile.mli ../utils/strongly_connected_components.mli ../utils/targetint.mli ../utils/terminfo.mli ../utils/warnings.mli ../driver/pparse.mli
       > Fatal error: cannot load shared library dllunix
       > Reason: dllunix.so: cannot open shared object file: No such file or directory
       > make[4]: *** [Makefile:407: stdlib_man/Stdlib.3o] Error 2
       > make[4]: Leaving directory '/build/ocaml-4.09.1/ocamldoc'
       > make[3]: *** [Makefile:1090: ocamldoc] Error 2
       > make[3]: Leaving directory '/build/ocaml-4.09.1'
       > make[2]: *** [Makefile:448: all] Error 2
       > make[2]: Leaving directory '/build/ocaml-4.09.1'
       > make[1]: *** [Makefile:461: world] Error 2
       > make[1]: Leaving directory '/build/ocaml-4.09.1'
       > make: *** [/nix/store/0rawfy9g1y4c2h4s60sjm6m80cri92n3-Makefile.nixpkgs:14: nixpkgs_world_bootstrap_world_opt] Error 2
       For full logs, run:
       	nix log /nix/store/3frsr8hfh9rbyyx4sz6c3xrskkl0g3kx-ocaml-4.09.1.drv


For Ocaml 5.1 and 5.2:

       last 25 log lines:
       > "gawk -v ocamldoc=true -f ../../stdlib/expand_module_aliases.awk" \
       > -I ../../stdlib -I ../../otherlibs/dynlink -I ../../otherlibs/str -I ../../otherlibs/systhreads -I ../../otherlibs/unix -I ../../otherlibs/runtime_events -hide-warnings  ../../stdlib/sys.mli -dump  build/libref/sys.odoc
       > Fatal error: cannot load shared library dllunix
       > Reason: dllunix.so: cannot open shared object file: No such file or directory
       > Fatal error: cannot load shared library dllunix
       > Reason: dllunix.so: cannot open shared object file: No such file or directory
       > Fatal error: cannot load shared library dllunix
       > Reason: dllunix.so: cannot open shared object file: No such file or directory
       > Fatal error: cannot load shared library dllunix
       > Reason: dllunix.so: cannot open shared object file: No such file or directory
       > make[5]: *** [Makefile:44: build/libref/camlinternalFormatBasics.odoc] Aborted (core dumped)
       > make[5]: *** Waiting for unfinished jobs....
       > make[5]: *** [Makefile:44: build/libref/stdlib.odoc] Aborted (core dumped)
       > make[5]: *** [Makefile:44: build/libref/sys.odoc] Aborted (core dumped)
       > make[5]: *** [Makefile:44: build/libref/either.odoc] Aborted (core dumped)
       > make[5]: Leaving directory '/build/ocaml-5.0.0/api_docgen/ocamldoc'
       > make[4]: *** [Makefile:23: ocamldoc-man] Error 2
       > make[4]: Leaving directory '/build/ocaml-5.0.0/api_docgen'
       > make[3]: *** [Makefile:1187: manpages] Error 2
       > make[3]: Leaving directory '/build/ocaml-5.0.0'
       > make[2]: *** [Makefile:315: all] Error 2
       > make[2]: Leaving directory '/build/ocaml-5.0.0'
       > make[1]: *** [Makefile:334: world] Error 2
       > make[1]: Leaving directory '/build/ocaml-5.0.0'
       > make: *** [/nix/store/0rawfy9g1y4c2h4s60sjm6m80cri92n3-Makefile.nixpkgs:14: nixpkgs_world_bootstrap_world_opt] Error 2
       For full logs, run:
       	nix log /nix/store/bpn9rzv23cmlq1phdj9xwpnvw0d15lbn-ocaml-5.0.0.drv


Ocaml 5.3 builds fine.

for Ocaml 5.4

       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2iky36ykxw2bhj1366cf2qhx8d815mgc-ocaml-5.4.0.tar.xz
       > source root is ocaml-5.4.0
       > setting SOURCE_DATE_EPOCH to timestamp 1760001669 of file "ocaml-5.4.0/yacc/wstr.c"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./build-aux/config.guess
       > Running phase: configurePhase
       > fixing libtool script ./build-aux/ltmain.sh
       > ./configure
       > patching script interpreter paths in ./configure
       > ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh"
       > configure flags: --disable-static -prefix /nix/store/x01xw1rd6zfw4phdbljfqhrj77vkb0m2-ocaml-5.4.0 --host=x86_64-unknown-linux-gnu --target=x86_64-unknown-linux-musl
       > configure: Configuring OCaml version 5.4.0
       > checking build system type... x86_64-pc-linux-gnu
       > checking host system type... x86_64-unknown-linux-gnu
       > checking target system type... x86_64-unknown-linux-musl
       > checking for csc... no
       > checking if the installed OCaml compiler can build the cross compiler... ./configure: line 4348: ocamlc: command not found
       > no (5.4.0 vs )
       > configure: error: exiting
       For full logs, run:
        nix log /nix/store/2x9gfzf2d6jpjl6r7cpl94jff0m6qpn4-ocaml-5.4.0.drv
```
### Additional context

discovered in https://github.com/NixOS/nixpkgs/pull/486114

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260206-dev_684aba0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/zitrone/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/zitrone/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/zitrone/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/zitrone/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/zitrone/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/11m0dvb21z8hfn59nsp986zn5ry9h06a-lix-2.95.0-pre20260206-dev_684aba0/share`
 - nixpkgs: `/nix/store/jjg10vvry6afphbwmx41s0jvsf9rx9wp-source`

### Notify maintainers

@NixOS/ocaml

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490310
