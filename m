From: "exil0867" <exil0867@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/age: nixos-rebuild-ng activation regression with passphrase-protected SSH identities
Date: Fri, 20 Mar 2026 18:55:48 +0000
Message-ID: <501709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501709
X-GitHub-Login: exil0867
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After updating `nixpkgs-unstable`, `sudo nixos-rebuild switch --flake ...` started failing during NixOS activation when `agenix` decrypts secrets using a passphrase-protected SSH identity configured via `age.identityPaths`.

  My configuration uses:

  ```nix
  age.identityPaths = [ "/home/exil0681/.ssh/id_ed25519" ];
```
  That SSH key is passphrase-protected. This workflow previously worked with an older flake.lock, and agenix itself did not change in the lockfile.

  The failure now happens during activation under nixos-rebuild-ng when switch-to-configuration is executed through systemd-run, where no usable stdin/TTY is available for age to prompt for the SSH key passphrase.

### Steps to reproduce

  1. Configure `agenix` on NixOS and set:
     ```nix
     age.identityPaths = [ "/home/username/.ssh/id_ed25519" ];

  2. Make sure /home/username/.ssh/id_ed25519 is passphrase-protected.
  3. Encrypt one or more activation-time secrets to that identity and reference them through age.secrets.
  4. Run:

     sudo nixos-rebuild switch --flake path:.#host
  5. Observe activation failing when age tries to prompt for the SSH key passphrase.

### Expected behaviour

`nixos-rebuild switch` should not regress across a nixpkgs update for an existing NixOS `age`/`agenix` setup.

  If passphrase-prompting identities are no longer supported during activation under `nixos-rebuild-ng`, that behavior change should be clearly documented or handled more explicitly instead of failing only at activation time with `/dev/tty` errors.

### Screenshots

<img width="1185" height="666" alt="Image" src="https://github.com/user-attachments/assets/fb48de96-c8d9-4a77-bb2b-bebf853ddbac" />

### Relevant log output

```console
Starting [systemd-run] /nix/store/6mc6ffx8x94npvdp9xhs1y22l240ixs0-nixos-system-kairos-26.05.20260318.b40629e/bin/switch-to-configuration switch...
  Started [systemd-run] /nix/store/6mc6ffx8x94npvdp9xhs1y22l240ixs0-nixos-system-kairos-26.05.20260318.b40629e/bin/switch-to-configuration switch.
  Checking switch inhibitors... done
  switching to system configuration /nix/store/6mc6ffx8x94npvdp9xhs1y22l240ixs0-nixos-system-kairos-26.05.20260318.b40629e
  activating the configuration...
  [agenix] creating new generation in /run/agenix.d/2
  [agenix] decrypting secrets...
  decrypting '/nix/store/v00ccgjdpwrw3b4g2y3azd7wmb7p5kz6-sync.age' to '/run/agenix.d/2/immich/sync'...
  age: error: failed to obtain passphrase: could not read passphrase for "/home/exil0681/.ssh/id_ed25519": standard input is not a terminal, and /dev/tty is not
  available: open /dev/tty: no such device or address
  age: report unexpected or unhelpful errors at https://filippo.io/age/report
  decrypting '/nix/store/z4059ggjp5qjp7skw20mmpj25y9wy3ac-token.age' to '/run/agenix.d/2/metrics/token'...
  age: error: failed to obtain passphrase: could not read passphrase for "/home/exil0681/.ssh/id_ed25519": standard input is not a terminal, and /dev/tty is not
  available: open /dev/tty: no such device or address
  Activation script snippet 'agenixInstall' failed (1)
  Activation script snippet 'agenixChown' failed (1)
  Failed to run activate script
  Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --wait --no-ask-password --quiet --service-type=exec --unit=nixos-
  rebuild-switch-to-configuration-e7079458 /nix/store/6mc6ffx8x94npvdp9xhs1y22l240ixs0-nixos-system-kairos-26.05.20260318.b40629e/bin/switch-to-configuration switch'
  returned non-zero exit status 4.
```

### Additional context

This is a regression.

  The problem started after updating `nixpkgs-unstable` from:

  - `aca4d95fce4914b3892661bcb80b8087293536c6`

  to:

  - `c06b4ae3d6599a672a6210b7021d699c351eebda`

  A later failing system generation was built from:

  - `b40629e`

  `agenix` itself did not change in the lockfile.

  From local inspection, the regression appears tied to `nixos-rebuild-ng` changing how activation is executed under `systemd-run`, removing the stdio/TTY behavior this setup previously relied on.

  It makes sense that activation-time secrets are better served by non-interactive host identities. However, since this behavior changed across a nixpkgs update without any agenix update, it appears to be a nixpkgs / nixos-rebuild-ng regression from the user perspective.

  Related agenix issue for context:
  - ryantm/agenix#371

### System metadata

➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`


### Notify maintainers

@tazjin 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501709
