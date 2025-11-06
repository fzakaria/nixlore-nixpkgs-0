From: "IntangibleW" <IntangibleW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: megacmd: Crash after typing commands
Date: Thu, 06 Nov 2025 12:04:54 +0000
Message-ID: <459126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459126
X-GitHub-Login: IntangibleW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

mega-cmd crash on receiving commands, may have something to do with libreadline.so.8.3.

### Steps to reproduce

Open mega-cmd in the terminal.
Type any commands and hit enter, mega-cmd crashes.

### Expected behaviour

mega-cmd can normally respond commands

### Screenshots

_No response_

### Relevant log output

```console
$ mega-cmd
MEGA CMD> help
MEGA CMD> Segmentation fault         （core dumped）mega-cmd


$ dmesg | grep mega-cmd:

[  223.893746] mega-cmd[4650]: segfault at 0 ip 00007f44d376acc5 sp 00007fff3004d2e0 error 4 in libreadline.so.8.3[32cc5,7f44d3751000+34000] likely on CPU 13 (core 5, socket 0)
[  329.267849] mega-cmd[4904]: segfault at 0 ip 00007feef3171cc5 sp 00007fffd8e66a80 error 4 in libreadline.so.8.3[32cc5,7feef3158000+34000] likely on CPU 15 (core 7, socket 0)
[  351.848551] mega-cmd[4924]: segfault at 0 ip 00007f71008ebcc5 sp 00007ffd1622bbd0 error 4 in libreadline.so.8.3[32cc5,7f71008d2000+34000] likely on CPU 3 (core 3, socket 0)
[  413.877816] mega-cmd[4995]: segfault at 0 ip 00007f68cefdfcc5 sp 00007ffc7b3eba30 error 4 in libreadline.so.8.3[32cc5,7f68cefc6000+34000] likely on CPU 3 (core 3, socket 0)
[  418.494503] mega-cmd[5159]: segfault at 0 ip 00007f324f2d2cc5 sp 00007ffc1d0ba2d0 error 4 in libreadline.so.8.3[32cc5,7f324f2b9000+34000] likely on CPU 3 (core 3, socket 0)
[  483.061755] mega-cmd[5449]: segfault at 0 ip 00007ff87add9cc5 sp 00007fff2fbfee80 error 4 in libreadline.so.8.3[32cc5,7ff87adc0000+34000] likely on CPU 6 (core 6, socket 0)
[  833.668150] mega-cmd[6179]: segfault at 0 ip 00007f716caf8cc5 sp 00007ffeddbfb680 error 4 in libreadline.so.8.3[32cc5,7f716cadf000+34000] likely on CPU 3 (core 3, socket 0)
[  905.563278] mega-cmd[6466]: segfault at 0 ip 00007f9b04ff2cc5 sp 00007ffcfc39b5d0 error 4 in libreadline.so.8.3[32cc5,7f9b04fd9000+34000] likely on CPU 6 (core 6, socket 0)
[ 1395.671791] mega-cmd[7264]: segfault at 0 ip 00007fed082dacc5 sp 00007ffd4981eda0 error 4 in libreadline.so.8.3[32cc5,7fed082c1000+34000] likely on CPU 12 (core 4, socket 0)
[ 1413.085185] mega-cmd[7301]: segfault at 0 ip 00007efc24475cc5 sp 00007ffd4889d140 error 4 in libreadline.so.8.3[32cc5,7efc2445c000+34000] likely on CPU 7 (core 7, socket 0)
[ 1422.129961] mega-cmd[7327]: segfault at 0 ip 00007f080ceb0cc5 sp 00007fff3a249ba0 error 4 in libreadline.so.8.3[32cc5,7f080ce97000+34000] likely on CPU 7 (core 7, socket 0)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@lunik1 @UlyssesZh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/459126
