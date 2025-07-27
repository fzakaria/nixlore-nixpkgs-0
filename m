From: "Boom-Hacker" <Boom-Hacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PANIC: Cannot find AVD system path. Please define ANDROID_SDK_ROOT
Date: Sun, 27 Jul 2025 04:44:12 +0000
Message-ID: <428766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428766
X-GitHub-Login: Boom-Hacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

beforespace@nixos:~/ > emulator @testing                 
INFO         | Android emulator version 35.6.9.0 (build_id 13473012) (CL:N/A)
INFO         | Graphics backend: gfxstream
INFO         | checking ANDROID_HOME for valid sdk root.
INFO         | checking ANDROID_SDK_ROOT for valid sdk root.
WARNING      | ANDROID_SDK_ROOT is missing.
emulator: WARN: Cannot find valid sdk root from environment variable ANDROID_HOME nor ANDROID_SDK_ROOT,Try to infer from emulator's path
INFO         | guessed sdk root is /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9/libexec/android-sdk
WARNING      | platform-tools subdirectory is missing under /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9/libexec/android-sdk, please install it
INFO         | guessed sdk root /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9/libexec/android-sdk does not seem to be valid
INFO         | guessed sdk root is /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9/libexec
WARNING      | platform-tools subdirectory is missing under /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9/libexec, please install it
INFO         | guessed sdk root /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9/libexec does not seem to be valid
INFO         | guessed sdk root is /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9
WARNING      | platform-tools subdirectory is missing under /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9, please install it
INFO         | guessed sdk root /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9 does not seem to be valid
WARNING      | invalid sdk root /nix/store/2s0iclmvnxvyag6k00ml1ba4fdk3sl9n-android-sdk-emulator-35.6.9
emulator: WARN: Cannot find valid sdk root path.
PANIC: Cannot find AVD system path. Please define ANDROID_SDK_ROOT

### Steps to reproduce

{ config, lib, pkgs, ... }: {
    environment.systemPackages = [
    pkgs.androidenv.androidPkgs.androidsdk
  ];
}

emulator @testing

### Expected behaviour

emulator starts

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

beforespace@nixos:~/ > nix-shell -p nix-info --run "nix-info -m" --extra-experimental-features "flakes nix-command"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.38, NixOS, 25.05 (Warbler), 25.05.20250715.32a4e87`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `not found

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/428766
