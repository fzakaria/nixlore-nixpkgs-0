From: "martinm07" <martinm07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify: always starts in xwayland (regression from 25.11)
Date: Mon, 15 Jun 2026 11:42:02 +0000
Message-ID: <531950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531950
X-GitHub-Login: martinm07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

26.05 (or unstable)

### Describe the bug

Since upgrading nixpkgs from channel 25.11 to 26.05, Spotify has started ignoring flags to launch in Wayland mode, and has been stuck in XWayland. 
This happens even when directly setting the command-line arguments,
`spotify --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true`.

### Steps to reproduce

1. Use a Wayland compositor
2. Have `NIXOS_OZONE_WL` set to `1`.
3. Get Spotify from the 26.05 channel (or the unstable channel, as both are currently identical) and run, e.g. like `NIXPKGS_ALLOW_UNFREE=1 nix shell "nixpkgs/nixos-26.05#spotify" --impure --command spotify`.
4. Observe that Spotify is running as an XWayland window.

(Doing this but with Spotify from 25.11 you should observe that it is a Wayland window).

### Expected behaviour

Spotify should run in a Wayland window when `NIXOS_OZONE_WL` is set to `1`, or the command-line arguments are passed to Spotify directly.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.20260611.a037402`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/9figz32vbiblaw5x3li1hc8q9qwlwf27-source`

### Notify maintainers

@ftrvxmtrx @timokau @Ma27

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531950
