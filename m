From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tana: Can't record using microphone
Date: Thu, 14 May 2026 06:43:06 +0000
Message-ID: <520020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520020
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Creating a meeting and starting recording/transcription immediately stops the recording with a message on not available on this platform.

### Steps to reproduce

 1. run `nix run nixpkgs#tana`
 1. create a meeting
 1. Press start record and observe message
    ```text
    Capture audio failed
    System audio capture has been blocked on your system. Please check your system settings and permissions.
    ```    and in terminal:
    ```bash
    ❯ tana
    [1184907:0513/212559.553287:ERROR:components/dbus/xdg/request.cc:164] Request ended (non-user cancelled).
    [1184907:0513/212559.553319:ERROR:ui/base/accelerators/global_accelerator_listener/global_accelerator_listener_linux.cc:287] Failed to call BindShortcuts (error code 5).
    System audio capture not supported on this platform
    ```
### Expected behaviour

recording and transcript would ask for permission to use microphone and start recording and transcribing as expected.

### Screenshots

https://github.com/user-attachments/assets/4372ce10-15e6-487f-aa13-053bffe7e99b

### Relevant log output
```console
❯ nix run nixpkgs#tana --impure
[1601147:0514/083722.242075:ERROR:components/dbus/xdg/request.cc:164] Request ended (non-user cancelled).
[1601147:0514/083722.242104:ERROR:ui/base/accelerators/global_accelerator_listener/global_accelerator_listener_linux.cc:287] Failed to call BindShortcuts (error code 5).
System audio capture not supported on this platform
```
### Additional context

_No response_

### System metadata
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`
```
### Notify maintainers

@massix would you care helping me with making this to a PR that you think is acceptable?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520020
