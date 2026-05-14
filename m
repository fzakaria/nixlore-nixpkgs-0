From: "s0ssh" <s0ssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vital: juce::CURLSymbols::getLibcurlLock() segmentation fault during lazy libcurl dlopen
Date: Thu, 14 May 2026 21:48:31 +0000
Message-ID: <520218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520218
X-GitHub-Login: s0ssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Vital is using `libcurl` for online auth in the backend, which works fine in standalone mode, but not when loaded as a plugin under Bitwig Studio. I've tested with and without a logged-in user in `~/.vital/Vital.config`, and confirmed that it only segfaults when I'm logged-in.

### Steps to reproduce

- Build system config using the latest packaged version of Vital from `nixos-25.11`
- Load Vital under Bitwig Studio (Bitwig version/settings don't seem to matter) (CLAP/VST3)
- Log into Vital using a Vital.audio account
- Observe `SIGSEGV` crash

### Expected behaviour

Plugin should check license using Vital.audio account info via `libcurl` and initialize correctly.

### Screenshots

_No response_

### Relevant log output
```console
Relevant dmesg Output:

[1297232.061226] BitwigPluginHos[1374683]: segfault at 40 ip 000079b3eec19835 sp 000079b3ee9fd900 error 4 in Vital.clap[219835,79b3eead1000+d34000] likely on CPU 8 (core 4, socket 0)

Relevant disassembly - objdump -d /nix/store/hk3f8ll5sqwykgbi02ljqj1hhp445pll-vital-1.5.5/lib/clap/Vital.clap | grep -A5 -B5 "219835:"

  21981b:       e8 a0 7b eb ff          call   d13c0 <pthread_mutexattr_destroy@plt>
  219820:       e8 3b 27 00 00          call   21bf60 <_ZN4juce11CURLSymbols14getLibcurlLockEv>
  219825:       48 8d 3d a4 d9 07 01    lea    0x107d9a4(%rip),%rdi        # 12971d0 <_ZZN4juce11CURLSymbols14getLibcurlLockEvE2cs>
  21982c:       e8 df 7b eb ff          call   d1410 <pthread_mutex_lock@plt>
  219831:       49 8b 45 50             mov    0x50(%r13),%rax
  219835:       ff 50 40                call   *0x40(%rax)
  219838:       49 8d 5d 58             lea    0x58(%r13),%rbx
  21983c:       48 89 03                mov    %rax,(%rbx)
  21983f:       48 8d 3d 8a d9 07 01    lea    0x107d98a(%rip),%rdi        # 12971d0 <_ZZN4juce11CURLSymbols14getLibcurlLockEvE2cs>
  219846:       e8 25 7b eb ff          call   d1370 <pthread_mutex_unlock@plt>
  21984b:       48 83 3b 00             cmpq   $0x0,(%rbx)
```
### Additional context

It seems like this is an issue with the JUCE framework lazily loading `libcurl` to process plugin authorization/licensing/etc with `dlopen`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.83, NixOS, 25.11 (Xantusia), 25.11.20260510.8fd9daa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/43jk2n1njqk5hqb043r6rhjriav6fyb2-source`

### Notify maintainers

@PowerUser64 @l1npengtul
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
GitHub: https://github.com/NixOS/nixpkgs/issues/520218
