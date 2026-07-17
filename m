From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xdg: undeclared dependency on fuse
Date: Fri, 17 Jul 2026 02:19:13 +0000
Message-ID: <542790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542790
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

xdg-document-portal, from xdg-desktop-portal, requires fusermount3 but the module doesn't enable it for you or bake it in as a dependency:

```
× xdg-document-portal.service - flatpak document portal service
     Loaded: loaded (/etc/systemd/user/xdg-document-portal.service; linked-runtime; preset: ignored)
     Active: failed (Result: exit-code) since Wed 2026-07-15 22:12:18 MST; 13h ago
   Duration: 616us
 Invocation: 909a8af3855e4580abc3fef5fe3e21c8
    Process: 3334 ExecStart=/nix/store/1k0lx8x77f7rsdb34nxp29b5ixsj5sfy-xdg-desktop-portal-1.20.4/libexec/xdg-document-portal (code=exited, status=6)
   Main PID: 3334 (code=exited, status=6)
   Mem peak: 2.8M
        CPU: 10ms

Jul 15 22:12:18 clove systemd[2716]: Starting flatpak document portal service...
Jul 15 22:12:18 clove systemd[2716]: Started flatpak document portal service.
Jul 15 22:12:18 clove xdg-document-portal[3334]: Failed to call 'fusermount3': No such file or directory
Jul 15 22:12:18 clove xdg-document-portal[3334]: posix_spawn(p)() for fusermount3 failed: No such file or directoryFailed to call 'fusermount3': No such file or directory
Jul 15 22:12:18 clove xdg-document-portal[3334]: posix_spawn(p)() for fusermount3 failed: No such file or directoryerror: fuse init failed: Can't mount path /run/user/1000/doc
Jul 15 22:12:18 clove systemd[2716]: xdg-document-portal.service: Main process exited, code=exited, status=6/NOTCONFIGURED
Jul 15 22:12:18 clove systemd[2716]: xdg-document-portal.service: Failed with result 'exit-code'.
```

### Steps to reproduce

I don't really have the time to do a full root cause triage but I _suspect_ this should be reproducible if you just a sway desktop with the default `programs.sway.enable = true;`. Possibly with uwsm?

### Expected behaviour

`systemctl --user status --failed` reports no errors

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I was able to fix this by setting `programs.fuse.enable = true;`, so I think this should be included in the module definition.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: aarch64-linux, armv7l-linux, i686-linux, mips-linux, mipsel-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/audrey/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/audrey/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/audrey/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/audrey/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zmg5ayp5qpin0v4y6hfg684kvixldq0x-lix-2.95.2/share`
 - nixpkgs: `/nix/store/zlaiisdbxw9dbjrm2wb8vwf8a7nf024i-nixpkgs-src-patched`

### Notify maintainers

@minijackson I think? You're named in modules/config/xdg/portals/wlr.nix which is where I think the fix should go.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542790
