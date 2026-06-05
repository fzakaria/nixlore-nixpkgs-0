From: "anntnzrb" <anntnzrb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yashiki: init at 0.14.0
Date: Fri, 05 Jun 2026 04:50:29 +0000
Message-ID: <528221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528221
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `yashiki`, a macOS tiling window manager written in Rust.

The package builds the Rust workspace from source and installs:
- `yashiki`, `yashiki-layout-tatami`, and `yashiki-layout-byobu` binaries
- upstream zsh completion
- a minimal `.app` bundle at `$out/Applications/Yashiki.app`

The `.app` bundle uses upstream `Info.plist.template`, with `CFBundleExecutable` changed from upstream's bash launcher to the actual `yashiki` binary.

Both commits include `Assisted-by: OpenAI ChatGPT` trailers.

## Things done

- Built on platform(s)
  - [x] `aarch64-darwin`
  - [ ] `x86_64-darwin`
  - [ ] `x86_64-linux`
- For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = true`
  - [x] `sandbox = false`
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review rev HEAD --print-result` and `nixpkgs-review wip --staged -r upstream -b master -p yashiki --print-result`
- [x] Tested basic functionality of all binary files:
  - [x] `result/bin/yashiki version`
  - [x] `result/Applications/Yashiki.app/Contents/MacOS/yashiki version`
- [x] Tested version check hook during package build
- [x] Ran `nix-build lib/tests/maintainers.nix`
- [x] Ran `git diff --check`
- [x] Formatted changed Nix files with `nixfmt`

## nixpkgs-review result

```text
1 package built:
yashiki
```

Platform: `aarch64-darwin`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528221
base-commit: 38d9adc8caf6f834d22df4ed59afe9056e3e39a1
