From: "pieter0101" <pieter0101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lowfi: looking for non-existent shared object on non NixOS
Date: Tue, 16 Dec 2025 19:51:18 +0000
Message-ID: <471445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471445
X-GitHub-Login: pieter0101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Hello, lowfi fails to open on my Gentoo system with Nix. On NixOS & Darwin it works fine. My desktop session with pipewire, pulse, alsa, etc does NOT come from Nixpkgs but instead from the Gentoo repos.
```console
$ RUST_BACKTRACE=full COLORBT_SHOW_HIDDEN=1 lowfi -d
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM pulse
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM pulse
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM jack
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM jack
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM oss
ALSA lib pcm.c:2793:(snd_pcm_open_noupdate) Unknown PCM oss
Error:
   0: interfacing with audio failed
   1: A backend-specific error has occurred: ALSA function 'snd_pcm_open' failed with error 'No such device or address (6)'
   2: A backend-specific error has occurred: ALSA function 'snd_pcm_open' failed with error 'No such device or address (6)'

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
   1: color_eyre::config::EyreHook::into_eyre_hook::{{closure}}::hc0e71f6205775426
      at <unknown source file>:<unknown line>
   2: eyre::capture_handler::hc106a9a3692c41f1
      at <unknown source file>:<unknown line>
   3: eyre::error::<impl core::convert::From<E> for eyre::Report>::from::h9cf262007053a193
      at <unknown source file>:<unknown line>
   4: tokio::runtime::park::CachedParkThread::block_on::h7cabe405a781dfd8
      at <unknown source file>:<unknown line>
   5: tokio::runtime::runtime::Runtime::block_on::h627d34cbcafda0b4
      at <unknown source file>:<unknown line>
   6: lowfi::main::h0a711ef56253c1a1
      at <unknown source file>:<unknown line>
   7: std::sys::backtrace::__rust_begin_short_backtrace::h72c57139f7d6316e
      at <unknown source file>:<unknown line>
   8: std::rt::lang_start::{{closure}}::h419e04b3866db71d
      at <unknown source file>:<unknown line>
   9: std::rt::lang_start_internal::he65b8a7486903d75
      at <unknown source file>:<unknown line>
  10: main<unknown>
      at <unknown source file>:<unknown line>
  11: __libc_start_call_main<unknown>
      at <unknown source file>:<unknown line>
  12: __libc_start_main_alias_1<unknown>
      at <unknown source file>:<unknown line>
  13: _start<unknown>
      at <unknown source file>:<unknown line>

Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.
```
The path info is the same on NixOS as on my Gentoo system
```console
$ nix path-info --json /nix/store/mljgyg3b8zklyg3dgrc62smpvd7vigmd-lowfi-1.7.2
warning: '--json' without '--json-format' is deprecated; please specify '--json-format 1' or '--json-format 2'. This will become an error in a future release.
{
  "/nix/store/mljgyg3b8zklyg3dgrc62smpvd7vigmd-lowfi-1.7.2": {
    "ca": null,
    "deriver": "/nix/store/n674r3ibs2qljhvg940ccbv07xpdzcls-lowfi-1.7.2.drv",
    "narHash": "sha256-WZcWu2gWETVBOFV9OvOYT1FRY4qK9ZoCnxtK43wj55Y=",
    "narSize": 12526840,
    "references": [
      "/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0",
      "/nix/store/cm2986rrpqxbdjr46a7kxf1pgi2bwyss-alsa-lib-1.2.14",
      "/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib",
      "/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66"
    ],
    "registrationTime": 1765832293,
    "signatures": [
      "cache.nixos.org-1:ySj+4M+76NnLf1Q+bmcgbqPBsKSoOgGDTZ6sV+W8uhal1zdtXMEWd+o1D2V2G82l5UQDE+szXo5UqPI69l65AA=="
    ],
    "storeDir": "/nix/store",
    "ultimate": false,
    "version": 1
  }
}
```
### Steps to reproduce

1. `nix shell 'nixpkgs#lowfi'`
2. run lowfi

### Expected behaviour

Lowfi runs and plays audio without error and without bitching at me

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1-gentoo-dist, Gentoo, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/k4dmvcwjhkj47qblhcmzb8q9l71vaivd-nixpkgs/nixpkgs`

### Notify maintainers

@zsenai

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/471445
