From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode/vscodium: accessibility signal sounds do not work without libpulseaudio
Date: Sat, 11 Jul 2026 15:08:30 +0000
Message-ID: <540782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540782
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Accessibility signal sounds do not work in the Nixpkgs packages for both VS Code and VSCodium.
The same feature works correctly on Arch Linux.


### Steps to reproduce

1. Install `vscode` or `vscodium`.
2. Enable accessibility support (`"editor.accessibilitySupport": "on"`).
3. Run:

```text
Help: List Signal Sounds
```

4. Preview any signal sound.

## Actual behavior
No sound is played.

### Expected behaviour

The selected accessibility signal sound should be played.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Adding `libpulseaudio` to the runtime library path restores the accessibility signal sounds:

```nix
final: prev: {
  vscodium = prev.vscodium.overrideAttrs (old: {
    postFixup = (old.postFixup or "") + ''
      wrapProgram $out/bin/codium \
        --prefix LD_LIBRARY_PATH : ${
          prev.lib.makeLibraryPath [ prev.libpulseaudio ]
        }
    '';
  });
}
```

The same issue affects both the Nixpkgs VS Code and VSCodium packages.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260708.74cc63f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/5qw3x95j9knvxpadiw4ichgzcr44dq2q-source`


### Notify maintainers

@bobby285271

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540782
