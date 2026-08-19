From: "la122" <la122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv.emulateApp: doesn't work for platformVersion 37
Date: Wed, 19 Aug 2026 10:54:21 +0000
Message-ID: <554250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554250
X-GitHub-Login: la122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Can't get emulateApp to work for platformVersion 37.

### Steps to reproduce

1. Create a file like `emulator.nix` with
```nix
{
  pkgs ? import <nixpkgs> {
    config = {
      android_sdk.accept_license = true;
      allowUnfree = true;
    };
  },
}:
pkgs.androidenv.emulateApp {
  name = "emulator";
  platformVersion = "37.0"; # "37" doesn't even fetch an image
  abiVersion = "x86_64";
  systemImageType = "google_apis";
}
```
2. Build and run it with `nix-build emulator.nix && ./result/bin/run-test-emulator`

### Expected behaviour

Emulator supposed to start.
It works for platformVersion 36.

### Screenshots

_No response_

### Relevant log output
```console
Error: Package path is not valid. Valid system image paths are:
system-images;android-37.0;google_apis_ps16k;x86_64
null
```
### Additional context

We can workaround it by changing the path in `run-test-emulator` to the one in the error log
```diff
# Create a virtual android device
- yes "" | /nix/store/c49wdfdjasnq0hzql9gssi4zqnmzfsba-androidsdk/bin/avdmanager create avd --force -n device -k "system-images;android-37.0;google_apis;x86_64" -p $ANDROID_AVD_HOME/device.avd $NIX_ANDROID_AVD_FLAGS
+ yes "" | /nix/store/c49wdfdjasnq0hzql9gssi4zqnmzfsba-androidsdk/bin/avdmanager create avd --force -n device -k "system-images;android-37.0;google_apis_ps16k;x86_64" -p $ANDROID_AVD_HOME/device.avd $NIX_ANDROID_AVD_FLAGS
```
Setting `systemImageType = "google_apis_ps16k"` wouldn't fetch it, however
Omitting systemImageType doesn't fetch anything.
So we still have to fetch it with `systemImageType = "google_apis"`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.7813.0dd31db7e6db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/pcm4d4ckdzjmnn468fq5dn9cb7qh62lj-nixos-26.05/nixos`

### Notify maintainers

@numinit @JohnRTitor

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554250
