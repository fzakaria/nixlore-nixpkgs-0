From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scilab-bin: 6.1.1 -> 2027.0.0
Date: Sat, 10 Oct 2026 17:55:05 +0000
Message-ID: <572560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572560
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that there are two update PR's for scilab-bin.
https://github.com/NixOS/nixpkgs/pull/455256
https://github.com/NixOS/nixpkgs/pull/394823
However, both of them never got the GUI to work.
This PR has a full functional GUI.

## Things done
I added and removed build inputs based on
```
nix shell nixpkgs#patchelf -c patchelf --print-needed result/lib/thirdparty/jcef/libcef.so
nix shell nixpkgs#patchelf -c patchelf --print-needed result/thirdparty/java/bin/java
```
I added `__structuredAttrs`, `strictDeps` and finalAttrs.

To stop scilab form crashing at startup I added gdk-pixbuf, fontconfig and freetype to LD_LIBRARY_PATH.
To display graphs I added libGL.
This was tested with `plot(1:10)`.
The gtk3 was to remove this error at startup
```
Cannot find this look and feel:
[GTK look and feel - com.sun.java.swing.plaf.gtk.GTKLookAndFeel] not supported on this platform
```
I added `wrapGAppsHook3` to get the file picker to work.
However, only the launch scripts should be wrapped.
Therefore `dontWrapGApps = true;`.

I added a versionCheckHook.
This forced me to add `coreutils`, `gnugrep`, and `gnused` to the launchscripts PATH.
In the same vain I removed the hardcoded `/bin/` in the launch script.

## Things that needs to be done
The darwin version needs to be tested.
I do not have anything running Mac silicon.

I think the postFixup also need to be added to the Mac version

Closes  https://github.com/NixOS/nixpkgs/pull/455256
Closes https://github.com/NixOS/nixpkgs/pull/394823

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572560
base-commit: 78e40e9d6cea359f1bfc914467d48a5043d20064
