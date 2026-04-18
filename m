From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Sat, 18 Apr 2026 01:08:52 +0000
Message-ID: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I was using the new libldac-dec version from #507189. When I try to stream audio from my steamdeck to my PC over bluetooth, wireplumber simply segfaults:

```
(gdb) bt
#0  0x0000714174028af4 in ldaclib_decode () from /nix/store/pmljy5inv065071z92pxm86qxcfnf0rg-libldac-dec-2.0.72/lib/libldacBT_dec.so.2
#1  0x000071417402988c in ldacBT_decode () from /nix/store/pmljy5inv065071z92pxm86qxcfnf0rg-libldac-dec-2.0.72/lib/libldacBT_dec.so.2
#2  0x0000714174044696 in codec_decode () from /nix/store/7ybgf04mm4wsip8mlz52xn1fd2001h3c-pipewire-1.6.2/lib/spa-0.2/bluez5/libspa-codec-bluez5-ldac.so
#3  0x000071417412e926 in add_data () from /nix/store/7ybgf04mm4wsip8mlz52xn1fd2001h3c-pipewire-1.6.2/lib/spa-0.2/bluez5/libspa-bluez5.so
#4  0x00007141753c4816 in loop_iterate () from /nix/store/7ybgf04mm4wsip8mlz52xn1fd2001h3c-pipewire-1.6.2/lib/spa-0.2/support/libspa-support.so
#5  0x00007141838aeda3 in do_loop () from /nix/store/7ybgf04mm4wsip8mlz52xn1fd2001h3c-pipewire-1.6.2/lib/libpipewire-0.3.so.0
#6  0x00007141836fdd53 in start_thread () from /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6
#7  0x000071418378563c in __clone3 () from /nix/store/jms7zxzm7w1whczwny5m3gkgdjghmi2r-glibc-2.42-51/lib/libc.so.6
```

### Steps to reproduce

Run wireplumber+pipewire with the new libldac-dec. Receive audio over bluetooth.

### Expected behaviour

Works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511056
