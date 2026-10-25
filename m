From: "toimine" <toimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: many apps fail on a new Wine prefix as it can no longer initialise OpenGL
Date: Sun, 25 Oct 2026 14:24:25 +0000
Message-ID: <578819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578819
X-GitHub-Login: toimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I had updated Wine from some unknown version to 11.19, and switched from LXQt to just labwc, and now Wine can no longer use Vulkan, while it could before. I’ve tried it with or without dxvk, and I’ve tried disabling EGL like Google told me, but that did nothing, plus the switch to EGL happened way before this, and things still worked.
Maybe this should be reported over at WineHQ instead, but I’m reporting here in case it’s a NixOS thing specifically.

### Steps to reproduce

1. (maybe this matters?) Enable labwc as your composer, and noctalia-greeter as the display manager
2. Switch to unstable, I’m on commit 3ec636362e1816bc2f0888fa0fa2c69f1bc9e504
3. Add wineWow64Packages.unstableFull to your config
4. Delete your .wine folder so you have a vanilla prefix
5. Launch [thprac](https://github.com/RUEEE/thprac) (I used this specific version)
6. It doesn’t launch

### Minimal reproducer
```nix

```
### Expected behaviour

I don’t have logs from when it worked, but apps would launch just fine

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

log 1 (me executing `wine <thprac exe>`)

[log1.txt](https://github.com/user-attachments/files/33927921/log1.txt)

log 2 (me executing `DISPLAY= wine <thprac exe>` in case I’m accidentally using xwayland)

[log2.txt](https://github.com/user-attachments/files/33927924/log2.txt)

log 3 (`vulkaninfo` showing my gpu supports vulkan)

[log3.txt](https://github.com/user-attachments/files/33927925/log3.txt)

log 4 (`vulkaninfo --summary`)

[log4.txt](https://github.com/user-attachments/files/33927927/log4.txt)

a trimmed down configuration.nix because I’ve never used flakes, this should have everything relevant?

[configuration.nix.txt](https://github.com/user-attachments/files/33928018/configuration.nix.txt)

I’d paste them above, but the field doesn’t support them

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.58, NixOS, 26.11 (Zokor), 26.11pre1100280.3ec636362e18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/store/gvwa4kxxdali7jbwxb4x5wcxssabc9wy-nixos/nixos`

### Notify maintainers

(I had initially pinged wine maintainers, so they don’t fit any more)
@avnik @bendlas @jmc-figueira @kira-bruneau @7c6f434c @reckenrode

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578819
