From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-console: pasting from primary selection no longer works after NixOS version bump 25.11 -> 26.05
Date: Mon, 29 Jun 2026 08:47:30 +0000
Message-ID: <536581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536581
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Primary selection refers to the buffer which stores the latest selected texts and can typically be pasted by clicking the middle button of the mouse or by tapping with three fingers on the touchpad (cf. clipboard selection for C-c C-v).

Gnome Console used to support both selecting to and pasting from the primary selection until NixOS 25.11, but the pasting functionality stops working since NixOS 26.05. The text selected in Gnome Console can still paste to other applications, but nothing can be pasted to the Gnome Console.

I noticed that the `gnome-console` package has been upgraded from version `49.2` to `50.0` in Nixpkgs 26.05, so I starts a Gnome Console 49.2 instance overridden from the gnome-console package used in Nixpkgs 26.05, but the issue persists.

The pasting works fine in other terminal emulators like `st`.

### Steps to reproduce

1. Prepare a NixOS 26.05 setup with the Gnome desktop manager.
2. Open the Gnome Console either from the "Console" desktop entry in Application grid or by executing `kgx` from the Alt-F2 Run Command box.
3. Select some arbitrary texts in Gnome Console.
4. Click the middle button (or tap with three fingers on the touchpad) on the Gnome Console window.
5. See no texts pasted.
6. Start st via `nix-shell` or `nix run`.
7. Click the middle button (or tap with three fingers on the touchpad) on the st window.
8. See the text pasted.

### Expected behaviour

Gnome Console on NixOS 26.05 and above should support pasting from the primary selection by clicking the middle button or tapping with three fingers on the touchpad.

### Screenshots

The following screenshot shows the st window on the left and the Gnome Console window on the right.
On the st window, a `nix run` command is executing the Gnome Console 49.2 shown on the right.
On the Gnome Console window, a command `echo hello` has been executed, and the result string `hello` has been selected.
The st window contains the debugging output from the running Gnome Console program, while its last line contains a "hello" since I tapped on the st window with three fingers on the touchpad.

The specific command is `nix run --impure --expr "(import $(nix eval --raw nixpkgs-system#path) { }).gnome-console.overrideAttrs (finalAttrs: previousAttrs: { version = \"49.2\"; src = previousAttrs.src.overrideAttrs { hash = \"sha256-J7As6OiQ/49TyoXbeGsa41kD8LYyeBLwIk3AtUsQiNs=\"; }; })"`, where `nixpkgs-system` is my local Flake entry referencing the Nixpkgs flake input used by the NixOS configuration.

https://github.com/user-attachments/assets/d45775de-f09f-45bf-a3b0-206d7397c197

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

@zhaofengli @jtojnar @bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536581
