From: "alex-real14" <alex-real14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: devenv 2.3.1 is built with an ABI-incompatible libghostty-vt revision
Date: Tue, 15 Sep 2026 08:21:12 +0000
Message-ID: <563507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563507
X-GitHub-Login: alex-real14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The nixpkgs package for `devenv 2.3.1` crashes when it starts a reloadable shell:

```text
× Shell session error
   ─▶ terminal error: invalid value
   ─▶ invalid value
```

The terminal contents also become duplicated and partially overwritten when the crash occurs.

The same devenv source works when built through the upstream flake. I traced the difference to the Ghostty C library revision supplied by nixpkgs.

### System information

```text
System: x86_64-linux
NixOS nixpkgs revision: ef34387ddd751e1ab8857adf4676492d32eb24ec
nixpkgs devenv version: 2.3.1
Ghostty version: 1.3.1
TERM: xterm-ghostty
Nushell version: 0.115.1
```

The error also occurs when I launch devenv from Bash, so it does not appear to depend on Nushell.

### Steps to reproduce

Create a new project:

```console
$ mkdir scratch2
$ cd scratch2
$ devenv init
$ devenv shell --no-tui
```

The shell configuration evaluates and the entry tasks complete, but the reloadable terminal session then crashes:

```text
× Shell session error
   ─▶ terminal error: invalid value
   ─▶ invalid value
```

Disabling the reloadable shell avoids the crash:

```console
$ devenv shell --no-reload --no-tui
```

`devenv test` also succeeds.

### Tests used to isolate it

I tested the following builds from the same Ghostty session and with the same project:

| Build | Result |
|---|---|
| nixpkgs `devenv 2.2.2` | Works |
| upstream `devenv 2.3.0` from tag `v2.3` | Works |
| upstream `devenv 2.3.1` from tag `v2.3.1` | Works |
| nixpkgs `devenv 2.3.1` | Fails |
| nixpkgs `devenv 2.3.1` with `--no-reload` | Works |
| nixpkgs `devenv 2.3.1` rebuilt with the upstream Ghostty revision | Works |

The upstream 2.3.1 test was:

```console
$ nix run github:cachix/devenv/v2.3.1 -- version
devenv 2.3.1+2418e1b (x86_64-linux)

$ nix run github:cachix/devenv/v2.3.1 -- shell --no-tui
```

That entered the shell successfully.

### Suspected cause

Upstream devenv 2.3.1 pins Ghostty at:

```text
22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018
```

Its `Cargo.lock` pins `libghostty-rs` at:

```text
5988a0b78b4aa804d1c12e66bbfe662bd97d81c0
```

The upstream `flake.nix` says that the Ghostty revision must remain synchronized with `libghostty-rs` because the pre-1.0 C ABI has no compatibility guarantee.

The nixpkgs package instead supplies `pkgs.libghostty-vt` from Ghostty revision:

```text
88b4cd047fa627cdca6781bc7e7dc8b75a2cecb9
```

That is the Ghostty revision used by devenv 2.2.2, before devenv updated its Rust bindings and corresponding Ghostty pin.

I rebuilt the nixpkgs `devenv 2.3.1` derivation with only `libghostty-vt` replaced by a build from revision `22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018`. The rebuilt binary entered the reloadable shell successfully.

The override was equivalent to:

```nix
matchedLibghosttyVt = pkgs.callPackage "${ghostty}/nix/libghostty-vt.nix" {
  optimize = "ReleaseSafe";
};

pkgs.devenv.override {
  libghostty-vt = matchedLibghosttyVt;
}
```

Here, `ghostty` points to:

```text
github:ghostty-org/ghostty/22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018
```

This looks like an ABI mismatch between the Rust bindings used by devenv 2.3.1 and the older Ghostty C library supplied by nixpkgs.

### Expected behavior

The nixpkgs package should use the Ghostty revision expected by devenv 2.3.1. Running:

```console
$ devenv shell
```

should enter the reloadable shell without corrupting the terminal or returning `terminal error: invalid value`.

### Possible fix

Build devenv 2.3.1 against Ghostty revision:

```text
22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018
```

Since `libghostty-vt` does not promise ABI compatibility yet, it may be safer to pin the matching library in the devenv package instead of changing the global `libghostty-vt` package for every consumer.

cc @domenkozar @sandydoo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/563507
