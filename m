From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: crash on startup, missing 32-bit libraries & steam now requires user namespaces
Date: Thu, 28 May 2026 10:01:12 +0000
Message-ID: <525154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525154
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I am no longer able to start Steam without the log output below. I haven't changed anything in my config since the last successful Steam usage.

### Steps to reproduce

```nixos
programs.steam = {
    enable = true;
    protontricks.enable = true;
    extraCompatPackages = [ unstable.proton-ge-bin ];
    extest.enable = true;
  };
}
```

Thing I have tried, as I do not know how to reproduce the bug:
- Running from steam-unwrapped
- Adding bubblewrap to nix-shell
- 25.11 steam & nixos-unstable steam
- Adding the requirements in a nix-shell
- Disabling all Steam settings on NixOS aside from enable = true
- Adding missing libs through extraPackages

### Expected behaviour

Steam starts

### Screenshots

_No response_

### Relevant log output

```console
steam.sh[26844]: Error: You are missing the following 32-bit libraries, and Steam may not run:
libXtst.so.6
libXi.so.6
libgtk-x11-2.0.so.0
libpipewire-0.3.so.0
libpulse.so.0
libgdk_pixbuf-2.0.so.0
libvdpau.so.1
ERROR: ld.so: object '/nix/store/3cyms9d1gx03nc3kj4xf7jrqmgiwvni9-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
steam-runtime-check-requirements[26947]: W: Failed to execute child process ?/home/cat/.local/share/Steam/ubuntu12_32/steam-runtime/amd64/usr/libexec/steam-runtime-tools-0/srt-bwrap? (Not a directory)
steam.sh[26844]: Error: Steam now requires user namespaces to be enabled.

This requirement is the same as for Flatpak, which has more detailed
information available:
https://github.com/flatpak/flatpak/wiki/User-namespace-requirements
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.9, NixOS, 25.11 (Xantusia), 25.11.11278.b77b3de87756`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/01iswjxjivm7ll7pc9pdknk7b7jqr72k-nixos-25.11/nixos`

Running on Wayland & Niri

### Notify maintainers

@Atemu @K900 @mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525154
