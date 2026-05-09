From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/kernel: drop boot.vesa
Date: Sat, 09 May 2026 13:37:32 +0000
Message-ID: <518397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518397
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`boot.vesa` was deprecated back in 2020 (commit message at the time: *"Xorg now works better with modesetting, and you might want a different VESA vga setting, anyway"*) but was never removed. The default of `false` means almost no one is depending on it, and the few who are can inline its expansion themselves.

This PR removes the option using `mkRemovedOptionModule`, so anyone who still has `boot.vesa = true;` set will get a clear evaluation error pointing at the replacement:

```
boot.kernelParams = [ "vga=0x317" "nomodeset" ];
```

The headless profile already inlines those kernel params directly and doesn't need touching.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Verified eval: minimal NixOS config evaluates without warnings; setting `boot.vesa = true` now fails with the documented replacement instructions.
- NixOS Release Notes
  - [x] Module update: documented in `nixos/doc/manual/release-notes/rl-2605.section.md`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518397
base-commit: c03ba07ec4c5e92d79b23f237d73e02d6c1c85aa
