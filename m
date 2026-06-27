From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cantarell-fonts
Date: Sat, 27 Jun 2026 02:33:43 +0000
Message-ID: <535887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535887
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempting to build `cantarell-fonts` fails, likely due to afdko being bumped to major version 5, which isn't supported by upstream.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/333213648

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/iq3y265qkc7z769qdia3bs5j27snf4pq-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311 --libdir=/nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fon>
The Meson build system
Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: cantarell-fonts
Project version: 0.311
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program python3 found: YES (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3)
Program otfautohint found: YES (/nix/store/5hzp2n3a626c5x11j9j7f9rr89147ncx-python3.13-afdko-5.0.1/bin/otfautohint)
Program msgfmt found: YES (/nix/store/mnfvcwhr7nzgljrc4wqcbslkiz7hyb26-gettext-1.0/bin/msgfmt)
Build targets in project: 2

cantarell-fonts 0.311

  User defined options
    auto_features: enabled
    bindir       : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/bin
    buildtype    : plain
    includedir   : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/include
    infodir      : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/share/info
    libdir       : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/lib
    libexecdir   : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/libexec
    localedir    : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/share/locale
    mandir       : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/share/man
    prefix       : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311
    sbindir      : /nix/store/m3v046fwgzjkvskrrnyfsadfnq3him6a-cantarell-fonts-0.311/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/p09rxlcxr21s9lq7z1rcg5i03kgk9xim-ninja-1.13.2/bin/ninja
^MGenerating targets:   0% 0/2 [00:00<?, ?it/s]^M                                             ^MWriting build.ninja:   0% 0/28 [00:00<?, ?it/s]^M                       >
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
[1/2] Merging translations for appstream/org.gnome.cantarell.metainfo.xml
[2/2] Generating src/cantarell-variable-font with a custom command
FAILED: [code=1] src/Cantarell-VF.otf 
/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3 /build/source/scripts/make-variable-font.py ../src/Cantarell.designspace /nix/store/5hzp2n3a626c5x11j9j7f9rr89147ncx-python3.13-afdko-5.0.1/bin/otfautohint src/Cantarell-VF.otf
ERROR: 
Traceback (most recent call last):
  File "/build/source/scripts/make-variable-font.py", line 64, in <module>
    subprocess.check_call(
    ~~~~~~~~~~~~~~~~~~~~~^
        [
        ^
    ...<4 lines>...
        ]
        ^
    )
    ^
  File "/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/subprocess.py", line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/5hzp2n3a626c5x11j9j7f9rr89147ncx-python3.13-afdko-5.0.1/bin/otfautohint', '--exclude-glyphs', 'uni0424', '/build/source/build/src/Cantarell-VF.otf']' returned non-zero exit status 1.https:
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/eric/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/eric/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/eric/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/eric/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/eric/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/y4dad40mf23j5xa1sz30qjif7c1alqjc-lix-2.94.2/share`
 - channels(root): `"nixos-25.11, nixpkgs"`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

The package has no maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535887
