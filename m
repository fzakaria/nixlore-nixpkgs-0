From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easyeffects: fails to launch on nixos stable and unstable (25.11); QIODevice::write (QLocalSocket): device not open
Date: Thu, 09 Apr 2026 05:26:40 +0000
Message-ID: <508185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508185
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Whenever I try to launch easyeffects, it tries to launch the program, but eventually crashes after a few seconds, without opening anything.

With qpwgraph open, you can see easyeffects trying to connect modes, but when it crashes, all the nodes related to easyeffects disappears.

After removing the `easyeffects` folder from .config and .share, I get the output:

```

[nprevail@nixos:~]$ easyeffects -v
easyeffects 8.1.6

[nprevail@nixos:~]$ easyeffects 
QIODevice::write (QLocalSocket): device not open
```

### Steps to reproduce

Run easyeffects on NixOS 25.11

### Expected behaviour

easyeffects suddenly crashes without launching

### Screenshots

_No response_

### Relevant log output

```console
[nprevail@nixos:~]$ easyeffects 
easyeffects: presets_directory_manager.cpp:140  Old /home/nprevail/.config/easyeffects/irs directory detected. Migrating its files to /home/nprevail/.local/share/easyeffects/irs
easyeffects: presets_directory_manager.cpp:149  Could not copy any file. Aborting migration of /home/nprevail/.config/easyeffects/irs
easyeffects: presets_directory_manager.cpp:140  Old /home/nprevail/.config/easyeffects/rnnoise directory detected. Migrating its files to /home/nprevail/.local/share/easyeffects/rnnoise
easyeffects: presets_directory_manager.cpp:149  Could not copy any file. Aborting migration of /home/nprevail/.config/easyeffects/rnnoise
easyeffects: presets_directory_manager.cpp:140  Old /home/nprevail/.config/easyeffects/autoload/input directory detected. Migrating its files to /home/nprevail/.local/share/easyeffects/autoload/input
easyeffects: presets_directory_manager.cpp:149  Could not copy any file. Aborting migration of /home/nprevail/.config/easyeffects/autoload/input
easyeffects: presets_directory_manager.cpp:140  Old /home/nprevail/.config/easyeffects/autoload/output directory detected. Migrating its files to /home/nprevail/.local/share/easyeffects/autoload/output
easyeffects: presets_directory_manager.cpp:149  Could not copy any file. Aborting migration of /home/nprevail/.config/easyeffects/autoload/output
QIODevice::write (QLocalSocket): device not open
```

After removing the easyeffects folder from .share and .config, i get the following output:

```
[nprevail@nixos:~]$ easyeffects -v
easyeffects 8.1.6

[nprevail@nixos:~]$ easyeffects 
QIODevice::write (QLocalSocket): device not open
```

### Additional context

_No response_

### System metadata


[nprevail@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/sgz04vy3x5cvg9kqq9vlm93qi1n2pb6k-stdenv-linux
copying path '/nix/store/sgz04vy3x5cvg9kqq9vlm93qi1n2pb6k-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 25.11 (Xantusia), 25.11.8972.4e92bbcdb030`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/store/9y32dfhq48zfs0457l79k3l9bkcaz5hz-nixos-25.11/nixos`


### Notify maintainers

@getchoo 
@Aleksanaa 
@Gliczy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508185
