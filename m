From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro-mame
Date: Sat, 06 Jun 2026 14:28:06 +0000
Message-ID: <528815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528815
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. Check out at e8a1394ebfa6a0267ac1c26959e5672e755f6f85
1. `nix-build --pure -A libretro.mame`

### Can Hydra reproduce this build failure?

~~No~~
~~MY BAD [it's pending](https://hydra.nixos.org/build/331067627). But I was getting build failures before 95918485a3983a9402e0a0e2c245ff90cff2c444 too, while the previous few Hydra jobs are all green.~~
No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331067627

### Relevant log output
```console
Compiling src/mame/adc/super6.cpp...
g++    -MMD -MP -MP -D__LIBRETRO__ -DNDEBUG -DCRLF=2 -DLSB_FIRST -DFLAC__NO_DLL -DPUGIXML_HEADER_ONLY -DASMJIT_STATIC -DLUA_COMPAT_ALL -DLUA_COMPAT_5_1 -DLUA_COMPAT_5_2 -DPTR64=1 -I"../../../../../src/osd" -I"../../../../../src/>
during IPA pass: inline
../../../../../src/mame/act/apricotkb.cpp:373:1: internal compiler error: Segmentation fault
  373 | }
      | ^
0x24bc4db diagnostic_context::diagnostic_impl(rich_location*, diagnostic_metadata const*, diagnostic_option_id, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x24ce2ba internal_error(char const*, ...)
        ???:0
0x107cfb7 crash_signal(int)
        ???:0
0xb3d623 flow_loops_free(loops*)
        ???:0
0xe6aa49 loop_optimizer_finalize(function*, bool)
        ???:0
0xb67a43 release_function_body(tree_node*)
        ???:0
0xb70638 cgraph_node::release_body(bool)
        ???:0
0xb7114a cgraph_node::remove()
        ???:0
0xe3045c symbol_table::remove_unreachable_nodes(_IO_FILE*)
        ???:0
0x236f5ab (anonymous namespace)::pass_ipa_inline::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
make[3]: *** [act.make:655: ../../../../libretro/obj/x64/libretro/src/mame/act/apricotkb.o] Error 1
make[3]: *** Waiting for unfinished jobs....
...
make[2]: Leaving directory '/build/source/build/projects/retro/mame/gmake-linux'
make[1]: *** [makefile:1322: linux_x64] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile.libretro:343: build] Error 2
```
### Additional context

[output of `nix log /nix/store/g9jznhbc9napnzjz5gl1acjiqz1lxhcf-libretro-mame-0-unstable-2026-05-31.drv`](https://gist.github.com/YoshiRulz/29debdc4f48efa33e48747095b6ce36d)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 25.11 (Xantusia), 25.11.2222.b3aad468604d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/pq5i4y66xhcpcb0xylryk5j501zmhyq0-nixos-25.11/nixos`

### Notify maintainers

@aanderse @igorcafe @thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528815
