From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devin-desktop: Runtime segfault when launching the `devin` extension (x86_64-linux)
Date: Tue, 14 Jul 2026 19:11:22 +0000
Message-ID: <541912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541912
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After launching `devin-desktop` on x86-64 Linux, it attempts to run the built-in `devin` extension and segfaults.

```
           PID: 40823 (devin)
           TID: 40823 (devin)
           UID: 1000 (sec)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Tue 2026-07-14 10:54:31 PDT (1min 0s ago)
  Command Line: /nix/store/3fvpxc8awnrsskndrlmv366l0xm1328k-devin-desktop-3.4.22/lib/devin-desktop/resources/app/extensions/windsurf/devin/bin/devin acp
    Executable: /nix/store/3fvpxc8awnrsskndrlmv366l0xm1328k-devin-desktop-3.4.22/lib/devin-desktop/resources/app/extensions/windsurf/devin/bin/devin
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.chromium.Chromium-38908.scope
          Unit: user@1000.service
     User Unit: app-org.chromium.Chromium-38908.scope
         Slice: user-1000.slice
     Owner UID: 1000 (sec)
       Boot ID: e30bb12f712a49e88a96c6019f458aca
    Machine ID: b661c1fa50d440678de81b8ba308ed41
      Hostname: dervish
       Storage: /var/lib/systemd/coredump/core.devin.1000.e30bb12f712a49e88a96c6019f458aca.40823.1784051671000000.zst (present)
  Size on Disk: 518.7K
       Message: Process 40823 (devin) of user 1000 dumped core.
                
                Stack trace of thread 40823:
                #0  0x000073ec31743a1d n/a (/nix/store/3fvpxc8awnrsskndrlmv366l0xm1328k-devin-desktop-3.4.22/lib/devin-desktop/resources/app/extensions/windsurf/devin/bin/devin + 0x4d43a1d)
                ELF object binary architecture: AMD x86-64
```


### Steps to reproduce

Run `devin-desktop` on x86_64-linux. This will happen after the IDE launches (and remains usable). Or run the `devin` tool as per above.

### Expected behaviour

It works correctly on Darwin (which is built from an image) and crashes on Linux. I suspect we need to pull out the `devin` binary from the download and fix up its libraries.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/sec/.config/nix/nix.conf:/nix/store/bg0gls4jk4zhhdn1w7mkda8cf9bnlljm-plasma-workspace-6.7.2/etc/xdg/nix/nix.conf:/nix/store/016ygsvrwz8yg887fhqb0as0qrnbbg0v-kglobalacceld-6.7.2/etc/xdg/nix/nix.conf:/nix/store/cm9sgq6pxgzm9dhqifilwjj1k2p8zxm1-baloo-6.28.0/etc/xdg/nix/nix.conf:/home/sec/.config/kdedefaults/nix/nix.conf:/home/sec/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/sec/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/sec/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/sec/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2nw76vyah7afirff1b87c1a8k0bwidwd-lix-2.95.2/share`
 - channels(root): `"nixos-23.05"`
 - channels(sec): `""`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@xiaoxiangmoe 
@sarahec 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541912
