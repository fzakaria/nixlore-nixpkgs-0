From: "Bobini1" <Bobini1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stb: missing stb_vorbis.c
Date: Mon, 17 Nov 2025 05:18:17 +0000
Message-ID: <462473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462473
X-GitHub-Login: Bobini1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The package definition for stb on nixpkgs has the following code:
```nix
installPhase = ''
    runHook preInstall
    mkdir -p $out/include/stb
    cp *.h $out/include/stb/
    runHook postInstall
  '';
```

This fails to install the file `stb_vorbis.c` which serves both as a header and a source file, depending on whether `STB_VORBIS_HEADER_ONLY` is defined (like in most stb libraries but inverted).

My program depends on stb_vorbis, I need it provided by the package manager.

### Steps to reproduce

`nix shell nixpkgs#stb`

### Expected behaviour

`stb_vorbis.c` should be copied to the install location together with other header files.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bobini/.config/nix/nix.conf:/nix/store/bnjmz1w4ziiyq2pj0hkbbrz3cgcr876v-plasma-workspace-6.5.2/etc/xdg/nix/nix.conf:/nix/store/563g3fbz5yay284xf1gc3yj7shd68w0k-kglobalacceld-6.5.2/etc/xdg/nix/nix.conf:/nix/store/gfhkwfgxpq392z8dc00kbpvd6kmsbikq-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/bobini/.config/kdedefaults/nix/nix.conf:/nix/store/bnjmz1w4ziiyq2pj0hkbbrz3cgcr876v-plasma-workspace-6.5.2/etc/xdg/nix/nix.conf:/nix/store/563g3fbz5yay284xf1gc3yj7shd68w0k-kglobalacceld-6.5.2/etc/xdg/nix/nix.conf:/nix/store/gfhkwfgxpq392z8dc00kbpvd6kmsbikq-baloo-6.19.0/etc/xdg/nix/nix.conf:/home/bobini/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bobini/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bobini/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bobini/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/462473
