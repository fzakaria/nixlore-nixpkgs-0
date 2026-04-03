From: "novahahn" <novahahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: altus: registers wrong executable for autostart
Date: Fri, 03 Apr 2026 16:53:51 +0000
Message-ID: <506344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506344
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

If setting up Altus to start automatically using its settings, it registers a dynamic executable that NixOS cannot launch.

### Steps to reproduce

- In Altus' settings menu, enable autostart
- Reboot (I had to do this twice for some reason, the first time Systemsettings reported that the system had not tried to autostart Altus yet

### Expected behaviour

Altus starts automatically

### Screenshots

_No response_

### Relevant log output

```console
systemctl --user  status app-Altus@autostart
× app-Altus@autostart.service - Altus
     Loaded: loaded (/home/nova/.config/autostart/Altus.desktop; generated)
     Active: failed (Result: exit-code) since Fri 2026-04-03 18:44:56 CEST; 3min 22s ago
   Duration: 423us
 Invocation: 1ba5c701fb7e4afebace3e9f009c121c
       Docs: man:systemd-xdg-autostart-generator(8)
    Process: 2308 ExecStart=/nix/store/la6nqndxhnyarzfb9wjydanwv2967qyd-altus-5.7.2-extracted/Altus (code=exited, status=127)
   Main PID: 2308 (code=exited, status=127)
   Mem peak: 1.9M
        CPU: 6ms

Apr 03 18:44:56 dionysus systemd[1818]: Starting Altus...
Apr 03 18:44:56 dionysus Altus[2308]: Could not start dynamically linked executable: /nix/store/la6nqndxhnyarzfb9wjydanwv2967qyd-altus-5.7.2-extracted/Altus
Apr 03 18:44:56 dionysus Altus[2308]: NixOS cannot run dynamically linked executables intended for generic
Apr 03 18:44:56 dionysus Altus[2308]: linux environments out of the box. For more information, see:
Apr 03 18:44:56 dionysus Altus[2308]: https://nix.dev/permalink/stub-ld
Apr 03 18:44:56 dionysus systemd[1818]: Started Altus.
Apr 03 18:44:56 dionysus systemd[1818]: app-Altus@autostart.service: Main process exited, code=exited, status=127/n/a
Apr 03 18:44:56 dionysus systemd[1818]: app-Altus@autostart.service: Failed with result 'exit-code'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

@johnrtitor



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
GitHub: https://github.com/NixOS/nixpkgs/issues/506344
