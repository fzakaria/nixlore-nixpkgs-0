From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system76-keyboard-configurator: missing polkit policy file causes pkexec authentication failure
Date: Tue, 12 May 2026 18:24:20 +0000
Message-ID: <519503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519503
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`system76-keyboard-configurator` crashes on NixOS because the polkit policy file shipped in the upstream source (`debian/com.system76.pkexec.keyboardconfigurator.policy`) is not installed by the package. Without it, `pkexec` falls back to the generic `org.freedesktop.policykit.exec` action, which fails.

## Steps to reproduce

1. Install `system76-keyboard-configurator` via `environment.systemPackages`
2. Run `system76-keyboard-configurator`

## What happens

pkexec prompts for authentication using `org.freedesktop.policykit.exec` (the fallback generic action), authentication fails with "Not authorized", and the app panics:

```
[INFO  system76_keyboard_configurator::main_window] Not running as root, spawning daemon with pkexec
==== AUTHENTICATING FOR org.freedesktop.policykit.exec ====
Authentication is needed to run `...system76-keyboard-configurator-wrapped --daemon' as the super user
Authenticating as: vladi
Password:
==== AUTHENTICATION FAILED ====
Error executing command as another user: Not authorized

thread 'main' panicked at backend/src/daemon/client.rs:42:17:
Failed to start daemon with pkexec
```

## Root cause

Two issues in `postInstall`:

1. `debian/com.system76.pkexec.keyboardconfigurator.policy` is never installed to `$out/share/polkit-1/actions/`
2. Even if installed, the policy has `org.freedesktop.policykit.exec.path=/usr/bin/system76-keyboard-configurator` hardcoded — this won't match the Nix store path. Additionally, `wrapGAppsHook3` means `env::current_exe()` (used in `backend/src/daemon/client.rs`) returns the `-wrapped` binary path, not the outer wrapper.

## Suggested fix

Install the policy file in `postFixup` (after wrapping) and patch the path to the wrapped binary:

```nix
postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
  install -Dm444 debian/com.system76.pkexec.keyboardconfigurator.policy \
    $out/share/polkit-1/actions/com.system76.pkexec.keyboardconfigurator.policy
  substituteInPlace $out/share/polkit-1/actions/com.system76.pkexec.keyboardconfigurator.policy \
    --replace-fail '/usr/bin/system76-keyboard-configurator' \
    "$out/bin/.system76-keyboard-configurator-wrapped"
'';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519503
