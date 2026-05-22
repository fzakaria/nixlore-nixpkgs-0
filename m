From: "beeelias" <beeelias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stm32cubeprogrammer: init at 2.22.0
Date: Fri, 22 May 2026 20:54:17 +0000
Message-ID: <523151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523151
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds STM32CubeProgrammer (STM32CubeProg) 2.22.0 — STMicroelectronics' all-in-one multi-OS programming tool for STM32 MCUs/MPUs.

Provides:
- `STM32CubeProgrammer` (JavaFX GUI) — wrapped in `buildFHSEnv` because the Java code `Runtime.exec()`s `/bin/bash` in a few places.
- `STM32_Programmer_CLI`, `STM32_KeyGen_CLI`, `STM32_SigningTool_CLI` (plain autopatchelf'd binaries, no FHS needed).
- udev rules for ST-Link v2 / v2.1 / v3 and Segger J-Link (registers via `services.udev.packages`).
- `.desktop` entry and hicolor PNG icons.

### Notable design choices

- The upstream installer is an IzPack-driven JAR (`SetupSTM32CubeProgrammer_linux_64.zip` → `SetupSTM32CubeProgrammer-2.22.0.exe` is the JAR; the `.linux` ELF is a thin Java launcher). The build drives `java -jar <jar> -console` with a small Python expect-style helper because there is no public `auto-install.xml` and the panels (custom ST-branded analytics + components) make a static input file fragile. IzPack ends up calling `/bin/chmod` on its bundled `util/*.sh` scripts during the *postinstall* `<executable>` actions — those scripts only run in a real install (`util/copy_jre_linux.sh`, etc.), so the helper acks the resulting `Enter O for OK, C to Cancel` prompt and the install phase sets the bits we actually need in `installPhase`.
- The bundled JRE 8 had JavaFX baked in. Modern OpenJDK ships JFX separately and the nixpkgs `openjfx21` is an exploded modular-sdk that can't be loaded via `--module-path`, so the GUI runs against `zulu21.override { enableJavaFX = true; }`.
- Source distribution is gated by an STMicroelectronics account, so `requireFile` is used with the published sha256 and a download message pointing to https://www.st.com/en/development-tools/stm32cubeprog.html .

### Notes

- `meta.license = unfree` (ST proprietary SLA0048).
- Verified on x86_64-linux: GUI launches into the connection screen, `STM32_Programmer_CLI --version` prints `STM32CubeProgrammer version: 2.22.0`, udev rules install under `lib/udev/rules.d/`.
- `auto-patchelf` ignores three deps that aren't required for the core flasher: `libcrypto.so.1.0.0` (wanted only by legacy `libssl.so` / `libstp11_SAM.so` for HSM/PKCS#11) and two `libQt5Core.so.5` references in `libFileManager.so.1` (residual from older Qt5 builds — the bundled Qt6 libs are what's actually used).

---

# Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [x] NixOS test(s) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) — N/A (GUI tool, no automated test)
  - [x] and/or package tests, or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) — manual: GUI launches, CLI `--version` works, udev rules install.
  - [x] made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) and [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523151
base-commit: d6884debd31187ee70acb51e6806c4fb3f497a0e
