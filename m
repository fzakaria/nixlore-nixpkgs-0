From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] herdr: point notify-send at libnotify store path
Date: Thu, 29 Oct 2026 08:14:49 +0000
Message-ID: <580423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580423
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ui.toast.delivery = "system"` does not work from `pkgs.herdr` unless `notify-send` happens to be on the user's `PATH`, and it fails without saying anything.

herdr has no notification library binding — it shells out, by name:
```rust
// src/platform/linux.rs
let mut cmd = command("notify-send");
cmd.arg("--app-name").arg("Herdr").arg("--").arg(title);
```
and a missing binary is a success:
```rust
Err(err) if err.kind() == std::io::ErrorKind::NotFound => return Ok(false),
```
The caller (`src/client/notifications.rs`) only `warn!`s on `Err`, so `Ok(false)` produces no notification and no log line. On a NixOS/Home-Manager system with libnotify not installed, `delivery = "system"` therefore looks enabled and does nothing.

### Change

`libnotify` is now a function argument and the Linux `postPatch` pins the program name to it:
```nix
substituteInPlace src/platform/linux.rs \
  --replace-fail 'let mut cmd = command("notify-send");' \
    'let mut cmd = command("${lib.getExe' libnotify "notify-send"}");'
```
This is the step numtide/llm-agents.nix applies to its herdr recipe (numtide/llm-agents.nix#8325), so the two recipes stay comparable.

Notes for review:

- Linux only, matching upstream's platform split: `src/platform/macos.rs` tries `terminal-notifier` and falls back to `osascript`, and Windows goes through WinRT, so neither needs it. Wrapping the binary with `--prefix PATH` would also work, but then the dependency would live in the wrapper rather than in the package's closure, and every pane herdr spawns would inherit a PATH that differs from the user's.
- This is not free: the closure grows from **77 MB to 110 MB** (+43%), because `libnotify` drags in glib, gdk-pixbuf and the image libraries (`libtiff`, `lerc`, …). Measured with `nix path-info -S` on both outputs from the same nixpkgs revision. It still looks like the right trade against the `--prefix PATH` alternative above, but it is a bigger number than "one more package" implies.

### AI/automation disclosure

Drafted with Pi (`deepseek-v4.1-flash`) as a coding assistant; disclosed in the commit via an `Assisted-by:` trailer. I reviewed the diff and verified the build and the resulting binary as described below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

### Verification (x86_64-linux, nixos-unstable)

- Built this `package.nix` through `pkgs.callPackage` against nixpkgs `3ec636362e1816bc2f0888fa0fa2c69f1bc9e504`: `/nix/store/lzrzb3qlha01jyal5rrfmi0xb57sykpc-herdr-0.9.5` builds, `herdr --version` reports `0.9.5`.
- `nix path-info -r` on that output now lists `libnotify-0.8.8` (it did not before), and the binary contains `/nix/store/hf9wcn…-libnotify-0.8.8/bin/notify-send` immediately followed by the `--app-name` / `Herdr` arguments, i.e. the patched call site is the one that runs.
- End-to-end, numtide/llm-agents.nix ships this same patch and was the configuration where the notification path was confirmed working; the diff here is byte-identical apart from placement inside the existing Linux `postPatch` branch.
- After the `lib.getExe'` / one-line-comment cleanup, rebuilt: `/nix/store/j5d6rbjjd01ywkaic152iv6wn6074i2p-herdr-0.9.5`, whose `bin/herdr` is byte-identical to the first build's (the two spellings resolve to the same store path).
- `nixpkgs-review` not run on this PR yet — happy to run it if a reviewer wants the numbers first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580423
base-commit: e82e2f9c0649ca051efda5c304403897cc0d26d0
