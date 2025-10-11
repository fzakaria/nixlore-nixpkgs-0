From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vte, darwin
Date: Sat, 11 Oct 2025 10:17:50 +0000
Message-ID: <450953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450953
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-shell -p remmina

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

TODO

### Relevant log output
```console
(FROM  nix log /nix/store/qx78aiskdja1fplfsq29d0qp70acy2ql-vte-0.80.3.drv)

       ^
../src/termprops.hh:649:38: note: in instantiation of function template specialization 'vte::terminal::impl::unparse_termprop_floating<double>' requested here
  649 |                         return impl::unparse_termprop_floating(std::get<double>(value));
      |                                      ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__charconv/to_chars_floating_point.h:38:1: note: 'to_chars' has been explicitly marked unavailable here
   38 | to_chars(char* __first, char* __last, double __value, chars_format __fmt);
      | ^
1 warning and 1 error generated.
[63/239] Compiling C++ object src/libvte-2.91.0.dylib.p/vte.cc.o
FAILED: [code=1] src/libvte-2.91.0.dylib.p/vte.cc.o 
clang++ -Isrc/libvte-2.91.0.dylib.p -Isrc -I../src -I. -I.. -Isrc/vte -I../src/vte -I/nix/store/2wsfr9fm6xzy0nrmisxdb01si4d1lyd4-cairo-1.18.4-dev/include/cairo -I/nix/store/khbn41nwaxvkgcjpj>
In file included from ../src/vte.cc:43:
In file included from ../src/vteinternal.hh:53:
../src/termprops.hh:434:36: error: 'to_chars' is unavailable: introduced in macOS 13.3
  434 |         if (auto [ptr, err] = std::to_chars(buf,
      |                                    ^
../src/termprops.hh:649:38: note: in instantiation of function template specialization 'vte::terminal::impl::unparse_termprop_floating<double>' requested here
  649 |                         return impl::unparse_termprop_floating(std::get<double>(value));
      |                                      ^
/nix/store/zzn2cvbh4gs4zvyv9p52kclqqvqrfb5x-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__charconv/to_chars_floating_point.h:38:1: note: 'to_chars' has been explicitly marked unavailable here
   38 | to_chars(char* __first, char* __last, double __value, chars_format __fmt);
      | ^
1 error generated.
[64/239] Compiling C++ object src/libvte-2.91.0.dylib.p/vteseq.cc.o
FAILED: [code=1] src/libvte-2.91.0.dylib.p/vteseq.cc.o
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/a412rr7xw2j7vz3valksjhibad8jg4xk-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450953
