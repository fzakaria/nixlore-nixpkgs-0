From: "dane-io" <dane-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gridtracker2: map fails to render when using Electron versions > 39
Date: Sun, 19 Jul 2026 23:55:16 +0000
Message-ID: <543656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543656
X-GitHub-Login: dane-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When using gridtracker2 installed normally, the map does not render (stays a blank, solid color) and the terminal output returns a flow of `Cannot read properties of undefined` errors when moving the cursor across the map.

I was able to get the map to work by forcing Electron 39, but this package is labelled as insecure and EOL.

### Steps to reproduce

I reproduced this with a regular install of gridtracker2 in both an x86_64 VM and on a Raspberry Pi 4:
```
  environment.systemPackages = with pkgs; [
    git
    xfce4-whiskermenu-plugin
    flrig
    wsjtx
    js8call
    qsstv
    gridtracker2
    pavucontrol
    fastfetch
    htop
    usbutils
  ];
```

### Expected behaviour

I expected the map to render using a currently supported version of Electron

### Screenshots

_No response_

### Relevant log output

```console
WindowError: Uncaught TypeError: Cannot read properties of undefined (reading 'readPixel') at file://nix/store/j9x54094l86k5wgqj8yqm388jf7qphyf-gridtracker2-2.260323.0/share/gridtracker2/resources/app.asar/src/renderer/lib/ol.js:2:438912
```

### Additional context

Thank you for the help!

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.39, NixOS, 26.05 (Yarara), 26.05.5591.fd1462031fde`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.8`
- channels(root): `"nixos-26.05"`
- nixpkgs: `/nix/store/snxhmyb92x00abvr1xwb85b74hncx9cj-nixos-26.05/nixos`

### Notify maintainers


@Cryolitia 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/543656
