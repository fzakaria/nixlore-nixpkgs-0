From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rvgl-launcher: init at 0.1.23.1030a4-rev1
Date: Fri, 20 Mar 2026 16:16:37 +0000
Message-ID: <501666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501666
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request adds the launcher and package manager for RVGL, the port of the Re-Volt video game.

Parent homepage: https://re-volt.gitlab.io
Homepage: https://re-volt.gitlab.io/rvgl-launcher
Download page: https://gitlab.com/re-volt/rvgl-launcher
Related site: https://rvgl.org

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test


## Notes
 - I have only been able to test on GNU/Linux, I don't know if it works on Darwin. That is why the platforms listed only include GNU/Linux at the moment.
 - Tested with a keyboard and an Xbox controller and only offline so far.
 - The game itself runs perfectly well when launched, although the log gives the warning:
```
Error loading libFLAC.so.12: libFLAC.so.12: cannot open shared object file: No such file or directory
Error loading libFLAC.so.8: libFLAC.so.8: cannot open shared object file: No such file or directory 
```
I have been unable to solve this warning. Adding `flac` to the targetPkgs does not provide those old libraries and I know of no extra commands to try to patch/link the old libraries to the new ones. The upstream binary where the hard linking is made to those old libraries also appears unavailable.

 - The unwrapped section works well in a non-FHS environment but the game itself when launched seems to require an FHS environment which is why there is a wrapped and non-wrapped section. I hope I have written the recipe correctly to provide both parts.
  - The gtk3 package is not strictly needed in the target packages but it will write constant errors to the log without it.
  - The p7zip package in the target packages is only needed by the actual game when launched, to manage the RVGL packages the game itself uses.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501666
base-commit: c1253ef64122d121d276aaa87123f212cefec15e
