From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cosmic-greeter: startup failure with "NoWaylandLib"
Date: Tue, 25 Nov 2025 13:54:21 +0000
Message-ID: <464940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464940
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

Hasty bug report as I'm expecting more people to hit this once #464392 is addressed. Please feel free to ignore this if it does not make sense: I'll send a PR once I find time to write one, but that'll be at least a day, and the below might be of use to someone before then.

(...and the root cause behind this issue and #464392 *might* be the same... but I definitely don't have time to confirm that right now, sorry!)

On NixOS  25.11.20251122.050e09e, cosmic-greeter running under Sway fails to start with:
```
$ RUST_BACKTRACE=1 /nix/store/5f2k624p567wldk6jsw8czaigsmlrl0q-cosmic-greeter-1.0.0-beta.6/bin/cosmic-greeter
The application panicked (crashed).
Message:  Create event loop: Os(OsError { line: 63, file: "/build/cosmic-greeter-1.0.0-beta.6-vendor/winit-0.30.5/src/platform_impl/linux/wayland/event_loop/mod.rs", error: NoWaylandLib })
Location: /build/cosmic-greeter-1.0.0-beta.6-vendor/iced_winit-0.14.0-dev/src/program.rs:185

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                                ⋮ 8 frames hidden ⋮
   9: iced_winit::program::run::h6887345ebf9500b6
      at <unknown source file>:<unknown line>
  10: cosmic::app::run::h230be63eb6cd0dbf
      at <unknown source file>:<unknown line>
  11: cosmic_greeter::locker::main::h158bdcf23059aa32
      at <unknown source file>:<unknown line>
  12: cosmic_greeter::main::hcff4f6b338e0a33b
      at <unknown source file>:<unknown line>
  13: std::sys::backtrace::__rust_begin_short_backtrace::h96664f9c5a1ecdc3
      at <unknown source file>:<unknown line>
  14: std::rt::lang_start::{{closure}}::h7a9a5970d078d782
      at <unknown source file>:<unknown line>
  15: std::rt::lang_start_internal::he65b8a7486903d75
      at <unknown source file>:<unknown line>
  16: main<unknown>
      at <unknown source file>:<unknown line>
  17: __libc_start_call_main<unknown>
      at <unknown source file>:<unknown line>
  18: __libc_start_main_alias_1<unknown>
      at <unknown source file>:<unknown line>
  19: _start<unknown>
      at <unknown source file>:<unknown line>

Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.
Run with RUST_BACKTRACE=full to include source snippets.
```
Although cosmic-greeter under Sway is probably not a particularly supported configuration, I suspect you'll hit this under cosmic-comp too once cosmic-comp itself is fixed.

This worked on 25.11.20251120.117cc7f.

### Steps to reproduce

Attempt to start cosmic-greeter under a functioning Wayland compositor.

### Expected behaviour

cosmic-greeter starts.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

The previous version of cosmic-greeter was linked to (among other things) libwayland:
```
$ scanelf -n /nix/store/yqxpi2pji7f5pjva934qxnffkwn0c0l1-cosmic-greeter-1.0.0-beta.6/bin/.cosmic-greeter-wrapped
 TYPE   NEEDED FILE
ET_DYN libpam.so.0,libxkbcommon.so.0,libgcc_s.so.1,libm.so.6,libc.so.6,ld-linux-x86-64.so.2,libEGL.so.1,libX11.so.6,libX11-xcb.so.1,libXcursor.so.1,libXi.so.6,l
ibxcb.so.1,libwayland-client.so.0,libwayland-egl.so.1,libvulkan.so.1 /nix/store/yqxpi2pji7f5pjva934qxnffkwn0c0l1-cosmic-greeter-1.0.0-beta.6/bin/.cosmic-greeter
-wrapped
```
The new one is not:
```
$ scanelf -n /nix/store/5f2k624p567wldk6jsw8czaigsmlrl0q-cosmic-greeter-1.0.0-beta.6/bin/.cosmic-greeter-wrapped
 TYPE   NEEDED FILE
ET_DYN libpam.so.0,libxkbcommon.so.0,libgcc_s.so.1,libm.so.6,libc.so.6,ld-linux-x86-64.so.2 /nix/store/5f2k624p567wldk6jsw8czaigsmlrl0q-cosmic-greeter-1.0.0-beta.6/bin/.cosmic-greeter-wrapped
```
I haven't tracked down yet where it lost that link, but I've hit what I'm reasonably sure is the same issue in a different project: it's the same one described in https://github.com/iced-rs/iced/issues/2385. winit opens libwayland with dlopen, which typically does not work on NixOS.

The nicest fix for NixOS would be to turn that off and "just" link to the library, but unfortunately the way winit makes this optional is as a Cargo feature, which we can't force-disable (if anything in cosmic-greeter's dependency tree enables it we lose).

So an easier fix is to add `${lib.makeLibraryPath [ wayland ]}` to LD_LIBRARY_PATH when wrapping cosmic-greeter (possibly similar to [this](https://github.com/NixOS/nixpkgs/blob/e94598aee5ff4708477367cec430d1916b292c06/pkgs/by-name/wl/wluma/package.nix#L55) other package in nixpkgs). I've confirmed running cosmic-greeter with just `wayland` added to LD_LIBRARY_PATH is sufficient to make it work under Sway (and I'll turn that into a PR once I have a spare moment to write and test it if nobody's beaten me to it: since I'm launching cosmic-greeter "by hand" (from a sway config file) I just confirmed it works by adding the LD_LIBRARY_PATH there, I haven't figured out how to properly fix nixpkgs's wrapper yet).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251122.050e09e`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`

("no multi-user" looks like a bug in nix-info: the way it checks for a nixbld group does not work on a channel-less system... I'll find or file a separate issue for that once I have time)

### Notify maintainers

@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @ahoneybun @drakon64 @michaelBelsanti @thefossguy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464940
