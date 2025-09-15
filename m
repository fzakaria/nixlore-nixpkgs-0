From: "anders130" <anders130@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vesktop: withSystemVencord breaks screensharing (soft crash)
Date: Mon, 15 Sep 2025 09:08:06 +0000
Message-ID: <443105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443105
X-GitHub-Login: anders130
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I am using [nixcord](https://github.com/KaylorBen/nixcord), which sets the `withSystemVencord` option to `true` by default. When I try to share my screen, `vesktop` soft-crashes and I can no longer share my screen.

If I explicitly set `withSystemVencord = false`, screensharing works as expected. This makes me think the [use_system_vencord.patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vesktop/use_system_vencord.patch) is broken.

The logs from `vesktop` are identical between the working and broken builds.

### Steps to reproduce

1. Install vesktop with:
    ```nix
    (final: prev: {
      vesktop = prev.vesktop.override {withSystemVencord = true;};
    })
    ```
3. Run vesktop
4. Log in to a Discord account
5. Join a voice channe
6. Try to share your screen.

### Expected behaviour

The screen should be shared and vesktop should not crash.

### Screenshots

_No response_

### Relevant log output

```console
[76471:0915/104836.427783:ERROR:egl_dmabuf.cc(609)] Failed to record frame: Error creating EGLImage - EGL_BAD_MATCH
[76471:0915/104836.427806:ERROR:shared_screencast_stream.cc(951)] Dropping DMA-BUF modifier: 144115188757659396 and trying to renegotiate stream parameters
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.05 (Warbler), 25.05.20250909.d179d77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jesse/.config/nix/nix.conf:/nix/store/2zd29kdyc54c8ybsmrb6q0km84qckb0a-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/jesse/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/jesse/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/jesse/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7xna18hv0w6h9nzkwm0ajd3f4bgnqbw1-lix-2.93.0/share`
 - nixpkgs: `/nix/store/24qw2z8xgh1zd36vm52ackgzj84qqq9b-source`


### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443105
