From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnvBubblewrap: missing Wayland socket support
Date: Thu, 12 Mar 2026 03:52:08 +0000
Message-ID: <499139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499139
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`buildFHSEnvBubblewrap` lacks explicit Wayland socket mounting, unlike X11 sockets. This prevents FHS-wrapped applications from running in native Wayland mode (they fall back to XWayland).

### Steps to reproduce

1. Use a Wayland compositor (e.g., niri, sway)
2. `nix profile install nixpkgs#chatbox`
3. `chatbox` - runs in XWayland (works)
4. `ELECTRON_OZONE_PLATFORM_HINT=wayland chatbox` - still runs in XWayland

### Expected behaviour

`ELECTRON_OZONE_PLATFORM_HINT=wayland` should enable native Wayland mode.

### Actual behaviour

App always falls back to XWayland regardless of `ELECTRON_OZONE_PLATFORM_HINT`.

### Additional context

X11 sockets are explicitly handled in `pkgs/build-support/build-fhsenv-bubblewrap/default.nix` but Wayland sockets are not. This may be the cause.

**Affected:** Packages using `appimageTools.wrapType2` or `buildFHSEnv`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05.20260308.9dcb002`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0`
 - nixpkgs: `/nix/store/w2jcgb8c6yph72nsksa6zmc8qdna8ys4-source`

### Notify maintainers

@c31io

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499139
