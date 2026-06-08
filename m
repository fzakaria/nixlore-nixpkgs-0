From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fingwit: init at 1.1.0
Date: Mon, 08 Jun 2026 14:12:13 +0000
Message-ID: <529539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529539
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

A Python GUI wrapper for libfprint. Allows user-friendly management of fingerprints.

Upstream: https://github.com/xapp-project/fingwit

Some notes about patches and fixes done in this packaging:
- Replaced hardcoded `/usr/share/...` paths with Nix store paths
- python `PAM` module name changed to `pam` (lowercase) in `pam_fingwit.py`
- "python3" in pam_fingwit.c replaced with full Nix store path pointing to python3
- meson_install_schemas.py shebang patched so it runs correctly during meson install
- `check_pam_fprintd_enabled` scans all of `/etc/pam.d/` instead of Debian-only `common-auth` to verify fprint authentication is enabled on the system
- XApp-specific icon names replaced with standard freedesktop equivalents

Other stuff worth mentioning:
- If fprint authentication is not enabled (`config.services.fprintd.enable`), the app will open to a page informing the user that `Fingerprint authentication disabled`, along with a button labeled "Enable".
   Clicking said button calls `pam-auth-update` under the hood, which is a Debian/Ubuntu exclusive tool. As a result, on NixOS nothing happens.
- If fprint authentication **_is_** enabled (`config.services.fprintd.enable = true;`), the user can find a "Disable fingerprint authentication" button in the top-left menu.
   Clicking this button on NixOS does nothing, due to the same reason as above.
- fingwit ships with its own PAM module (`lib/security/pam_fingwit.so`), which gates fingerprint authentication
   Below is an example of how it can be used in a NixOS config:

pam_fingwit.so module usage example
```nix
security.pam.services.custom-pam-service = {
  fprintAuth = true;
  rules.auth = {
    fprintd = {
      args = [
        "max-tries=3"
        "timeout=15"
      ];
    };

    fingwit = {
      enable = true;
      control = "[authinfo_unavail=1 default=ignore]";
      modulePath = "${pkgs.fingwit}/lib/security/pam_fingwit.so";
      order = 11300; # Order it before fprintd
      args = [
        "debug"
      ];
      settings.config_file = "${pkgs.fingwit}/share/pam-configs/fingwit";
    };
  };
};
```
I've confirmed this PAM module works as it should when unlocking an already active user session (screensaver).
For initial logins (reboot/power-on) where the user keyring requires a password to unlock or the user home dir is encrypted, this module should simply skip fprintd and prompt the user for a password.
I have not confirmed this behavior yet.

Related issue: https://github.com/NixOS/nixpkgs/issues/417966

### Discussion points
1. Should this package be added to `config.services.fprintd`, and maybe even enabled by default, as `config.services.fprintd.fingwit`?
2. Similarly as above, should the accompanying PAM module be added to `security.pam.services.<name>.fprintAuth`?

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529539
base-commit: a85faf45dfe5a8ea34b6979d8348743d52a96fa8
