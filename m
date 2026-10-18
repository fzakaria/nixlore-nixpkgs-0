From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unifi: add missing buildInput
Date: Sun, 18 Oct 2026 16:51:34 +0000
Message-ID: <575661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575661
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `stdenv.cc.cc.lib`, the build fails with the following message:
```
searching for dependencies of /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_sdnotify_jni.so
    libsystemd.so.0 -> found: /nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262/lib
setting RPATH to: /nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262/lib
searching for dependencies of /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_webrtc_jni.so
    libstdc++.so.6 -> not found!
    libgcc_s.so.1 -> not found!
skipping /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/aarch64/libubnt_sdnotify_jni.so because its architecture (AArch64) differs from target (x64)
skipping /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/aarch64/libubnt_webrtc_jni.so because its architecture (AArch64) differs from target (x64)
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_webrtc_jni.so
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_webrtc_jni.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575661
base-commit: 4f3c3a435f137426b54cdae04579c1133d677675
