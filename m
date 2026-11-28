From: "LucasOe" <LucasOe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian: startup and indexing error with `electron` >=44.11.5 and >=45.4.0.
Date: Sat, 28 Nov 2026 22:09:31 +0000
Message-ID: <594743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594743
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Obsidian currently displays an error on startup and fails to index vault files when packaged with the following Electron versions:

- Electron >= 44.11.5 (44.x)
- Electron >= 45.4.0 (45.x)

The regression appears to be related to [electron/electron#55119](https://github.com/electron/electron/pull/55119), although I haven't confirmed the exact cause.

### Steps to reproduce

1. Install Obsidian using nixos-unstable (78cc855)
2. Launch Obsidian
3. Observe the startup error
4. Open a vault and observe that files aren't indexed

### Minimal reproducer
```nix

```
### Expected behaviour

Obsidian should start normally and index the files in the selected vault.

### Screenshots

_No response_

### Relevant log output
```console
Uncaught Exception TypeError: Cannot read properties of undefined (reading 'origin')
    at Function.<anonymous> (/nix/store/vfkhdkiz2i6dqynyxdd1qick0idk1338-obsidian-1.15.1/share/obsidian/obsidian.asar/main.js:76:1098)
```
### Additional context

Obsidian doesn't officially support bug reports for unofficial installation methods such as NixOS.

Until the underlying issue is resolved, the following overlay can be used to downgrade Electron to 44.11.4:
```nix
nixpkgs.overlays = [
  (final: prev: {
    obsidian = prev.obsidian.override {
      electron = final.electron_44-bin.overrideAttrs (
        finalAttrs:
        let
          version = "44.11.4";

          tags = {
            x86_64-linux = "linux-x64";
            armv7l-linux = "linux-armv7l";
            aarch64-linux = "linux-arm64";
            aarch64-darwin = "darwin-arm64";
          };
          tag = tags.${final.stdenv.hostPlatform.system};
        in
        {
          src = final.fetchurl {
            url = "https://github.com/electron/electron/releases/download/v${version}/electron-v${version}-${tag}.zip";
            hash = "sha256-C0zwxA2YXXIFo3NBA7pwi1emxjIef54VzjzjJsjIZOY=";
          };
        }
      );
    };
  })
];
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 27.05 (Axolotl), 27.05.20261127.78cc855`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/b2w5xp6kjll9sfyg6mk4hw7819ln1mjl-source`

### Notify maintainers

@ConradMearns @zaninime @kashw2 @w-lfchen @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/issues/594743
