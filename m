From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: applications crashing while nixos-rebuild
Date: Thu, 21 May 2026 06:41:30 +0000
Message-ID: <522497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522497
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

If I have a flatpak running (brave or steam for instance) it will crash if I rebuild the system (`nixos-rebuild`).

### Steps to reproduce

- install brave (as user in my case)
- start brave
- rebuild the system (`nixos-rebuild switch`)
- Brave crashes

### Expected behaviour

Brave should stay open.

### Screenshots

_No response_

### Relevant log output

```console
PID: 4465 (brave)
           UID: 1000 (sven)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Tue 2026-05-19 20:41:01 CEST (9min ago)
  Command Line: $'/app/brave/brave --disable-features=WebAssemblyTrapHandler,DesktopPWAsRunOnOsLogin --no-default-browser-check'
    Executable: /app/brave/brave
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-flatpak-com.brave.Browser-2483521587.scope
          Unit: user@1000.service
     User Unit: app-flatpak-com.brave.Browser-2483521587.scope
         Slice: user-1000.slice
     Owner UID: 1000 (sven)
       Boot ID: d640dc0b0100493798b36092bf1b8a11
    Machine ID: 7d12db41181442f0b3962c997cfecc69
      Hostname: Yon
       Storage: /var/lib/systemd/coredump/core.brave.1000.d640dc0b0100493798b36092bf1b8a11.4465.1779216061000000.zst (present)
  Size on Disk: 96M
       Message: Process 4465 (brave) of user 1000 dumped core.
                
                Module /usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so without build-id.
                Module /usr/lib/x86_64-linux-gnu/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so
                Stack trace of thread 2:
                #0  0x000062e1c8d627ac n/a (/app/brave/brave + 0x75377ac)
                #1  0x000062e1c8d60637 n/a (/app/brave/brave + 0x7535637)
                #2  0x000062e1c8d6080a n/a (/app/brave/brave + 0x753580a)
                #3  0x000062e1c8d5029d n/a (/app/brave/brave + 0x752529d)
                #4  0x000062e1c8d4eba4 n/a (/app/brave/brave + 0x7523ba4)
                #5  0x000062e1c8d4e86d n/a (/app/brave/brave + 0x752386d)
                #6  0x000062e1c8d50fcf n/a (/app/brave/brave + 0x7525fcf)
                #7  0x000062e1c870eab5 n/a (/app/brave/brave + 0x6ee3ab5)
                #8  0x0000000000000000 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.7-zen2, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source

### Notify maintainers


@getchoo 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522497
