From: "stfl" <stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/iwd: add knownNetworks option
Date: Thu, 08 Oct 2026 23:23:53 +0000
Message-ID: <571920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571920
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `networking.wireless.iwd.knownNetworks`, which declares the networks iwd knows, keyed by SSID, in the format of an iwd network file, `iwd.network(5)`.

iwd reads a network's settings, its passphrase included, only from that network's own file under `/var/lib/iwd`. So the module writes the declared networks there in iwd's `ExecStartPre`:

- A value given as `{ _secret = "/path/to/file"; }` is read from that file when iwd starts and escaped for iwd's settings parser, so passphrases and EAP secrets never enter the Nix store. A network whose secret file is missing is skipped rather than failing iwd.
- The file name follows iwd's rules: the SSID, or `=` and its hex encoding when it holds anything but alphanumerics, spaces, `_` and `-`. The extension follows from the settings: `EAP-Method` gives `.8021x`, any other `Security` key `.psk`, none `.open`.
- `/var/lib/iwd/.declared` lists the files written, so a network removed from the option has its file deleted, while networks added at runtime with `iwctl` or a frontend are left alone.

```nix
networking.wireless.iwd.knownNetworks = {
  "Home network" = {
    Security.Passphrase._secret = "/run/secrets/home-wifi";
    Settings.Hidden = true;
  };
  "Café".Settings.AutoConnect = false;
};
```

This takes up #201625, a draft since 2022, which stored passphrases in the Nix store and therefore left 802.1X networks out. With secrets read from files, both kinds work.

A new VM test, `nixosTests.iwd`, runs hostapd and iwd on `mac80211_hwsim` radios. A network with a non-ASCII SSID and the wpa_supplicant test's naughty passphrase is written, joined, and removed again through a specialisation, while a network added at runtime stays.

This change was written with the help of Claude Code (Claude Opus 5.5). I reviewed it and tested it with the VM test above and on two of my own machines.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571920
base-commit: 7bb5847c044474d903bdbb7748ddfd4f38449729
