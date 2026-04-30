From: "66Ton99" <66Ton99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] passbolt-api: init at 5.11.0
Date: Thu, 30 Apr 2026 22:17:52 +0000
Message-ID: <515210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515210
X-GitHub-Login: 66Ton99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Added `passbolt-api` 5.11.0 as a PHP Composer package.
- Added a `services.passbolt-api` NixOS module that configures PHP-FPM, nginx, runtime state, local MariaDB setup, SMTP settings via files, and a systemd timer for the Passbolt email queue.
- Patched Passbolt's bootstrap to register an `ssl` request detector needed by CakePHP 5 based runtime paths.

## Validation

- `git diff --check`
- `nix eval --impure --expr 'let system = import ./nixos { configuration = { pkgs, ... }: { boot.loader.grub.enable = false; fileSystems."/" = { device = "test"; fsType = "ext4"; }; services.passbolt-api = { enable = true; hostName = "passbolt.example.test"; publicUrl = "http://passbolt.example.test"; }; system.stateVersion = "25.11"; }; }; in system.config.systemd.services.passbolt-api-setup.description'`
- `nix eval --impure --json --expr 'let system = import ./nixos { configuration = { pkgs, ... }: { boot.loader.grub.enable = false; fileSystems."/" = { device = "test"; fsType = "ext4"; }; services.passbolt-api = { enable = true; hostName = "passbolt.example.test"; publicUrl = "https://passbolt.example.test"; nginx.virtualHostConfig = { forceSSL = true; enableACME = true; }; email = { host = "smtp.example.test"; port = 587; tls = true; usernameFile = "/run/keys/smtp-user"; passwordFile = "/run/keys/smtp-pass"; }; }; system.stateVersion = "25.11"; }; }; in { setup = system.config.systemd.services.passbolt-api-setup.serviceConfig.LoadCredential; timer = system.config.systemd.timers.passbolt-api-email-queue.timerConfig.OnUnitActiveSec; secureCookies = system.config.services.passbolt-api.secureCookies; forceSSL = system.config.services.passbolt-api.forceSSL; }'`
- Linux package build on a NixOS host: `/nix/store/kd7057br7zlqjvl70q9c4c776jsshrcg-passbolt-api-5.11.0`
- Deployed and smoke-tested on a NixOS VM with Passbolt healthcheck and email delivery.

## Notes

A local Darwin build of the package is intentionally not relevant because the package is limited to `lib.platforms.linux`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515210
base-commit: 6942ec0c84a904b017ac969180d6c6fd33127a90
