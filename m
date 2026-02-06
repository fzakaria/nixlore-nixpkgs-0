From: "JonathanTroyer" <JonathanTroyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/regreet: fix extraCss store paths written as literal text
Date: Fri, 06 Feb 2026 22:18:40 +0000
Message-ID: <487771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487771
X-GitHub-Login: JonathanTroyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`lib.isPath` only matches Nix path literals, not strings containing store paths. When `extraCss` is set to a derivation's `.outPath` (a string like `"/nix/store/..."`), the condition falls through to the `text` branch, writing the store path as literal CSS content instead of using it as a file source.

This adds `lib.isStorePath` to the condition so string store paths are correctly handled via `source`.

Ref: https://github.com/nix-community/stylix/issues/2190

## Things done

- [x] Tested using sandboxing ([nix.settings.sandbox = true](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for rebuilds
- [x] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
- [x] Ensured that relevant tests are passing
- [x] Meets [Nixpkgs contribution standards](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/487771
base-commit: d563dac0797fa207c3b5478d055ebaf75985e5e6
