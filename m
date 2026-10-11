From: "AprilGrimoire" <AprilGrimoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.qtile 0.37.1 on 26.05 uses incompatible wlroots 0.19
Date: Sun, 11 Oct 2026 12:08:57 +0000
Message-ID: <572786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572786
X-GitHub-Login: AprilGrimoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Stable (26.05), revision `6fcc160353f63555b560f25588925133c8f61f2a`.

### Steps to reproduce

On `x86_64-linux` with flakes enabled:

```console
nix build --no-link --print-build-logs \
  'github:NixOS/nixpkgs/6fcc160353f63555b560f25588925133c8f61f2a#python3Packages.qtile'
```

This standalone build fails while compiling Qtile's Wayland backend. It also blocks `nixos-rebuild` when `services.xserver.windowManager.qtile.enable = true;` is set.

Expected result: Qtile builds successfully.

### Relevant log output

```text
cursor.c:668:41: error: implicit declaration of function ‘wlr_xcursor_image_get_buffer’; did you mean ‘wlr_xcursor_theme_get_cursor’? [-Wimplicit-function-declaration]
cursor.c:669:55: error: passing argument 2 of ‘wlr_xwayland_set_cursor’ from incompatible pointer type [-Wincompatible-pointer-types]
/nix/store/qyxywll9yj3jdas3w69qjnvcp3iw0dcn-wlroots-0.19.3/include/wlroots-0.19/wlr/xwayland/xwayland.h:282:18: note: expected ‘uint8_t *’ {aka ‘unsigned char *’} but argument is of type ‘struct wlr_buffer *’
cursor.c:669:13: error: too few arguments to function ‘wlr_xwayland_set_cursor’; expected 7, have 4
```

Failing derivation: `/nix/store/yzxxghxf05137c7qm59643k5nldcf88f-python3.13-qtile-0.37.1.drv`.

### Additional context

The [package call at the affected revision](https://github.com/NixOS/nixpkgs/blob/6fcc160353f63555b560f25588925133c8f61f2a/pkgs/top-level/python-packages.nix#L16679) still passes `wlroots = pkgs.wlroots_0_19`, resolving to wlroots 0.19.3. Qtile 0.37.1 uses the wlroots 0.20 API, following the dependency bump in [Qtile 0.37.0](https://github.com/qtile/qtile/blob/v0.37.1/CHANGELOG).

The original 0.37.0 update, [#550623](https://github.com/NixOS/nixpkgs/pull/550623), changed the dependency to `wlroots_0_20`. The stable backport, [#565603](https://github.com/NixOS/nixpkgs/pull/565603), updated Qtile from 0.36.0 to 0.37.1 without that dependency change. This appears to be a missing part of the backport.

Changing only the wlroots argument makes the standalone package build succeed, including its Python import check:

```nix
pkgs.python3Packages.qtile.override {
  wlroots = pkgs.wlroots_0_20;
}
```

The override uses wlroots 0.20.0 from the same pinned nixpkgs revision. Please update the Qtile package call on `release-26.05` to use `wlroots_0_20`.

### Can Hydra reproduce this build failure?

Not verified for Qtile 0.37.1. The job's `/latest` endpoint selects the latest successful build and currently points to [Qtile 0.36.0](https://hydra.nixos.org/build/346524632), which does not cover the affected version.

### System metadata

```text
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.05 (Yarara), 26.05.20261008.7c8764b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
```

The host is running the version above; the reproduced build uses the explicit `6fcc160...` revision in the command.

### Notify maintainers

@arjan-s @Sigmanificient ~@doronbehar~

### AI assistance disclosure

This bug was encountered by the human reporter while running `nixos-rebuild switch`. OpenAI Codex subsequently assisted with investigating the package sources, reproducing the standalone build failure, testing the workaround, and drafting this report.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572786
