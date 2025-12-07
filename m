From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Sun, 07 Dec 2025 17:08:35 +0000
Message-ID: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds [stremio-linux-shell](https://github.com/Stremio/stremio-linux-shell), the new client for Stremio on Linux.

Given that `qt5.qtwebengine` [will be dropped](https://github.com/NixOS/nixpkgs/pull/480196) in the near future due to being vulnerable, I think now is a good time to drop the old `stremio` package that still depends on `qt5.qtwebengine` (I'll do that in a separate PR) and init `stremio-linux-shell` as a replacement (at least on Linux). Looking at upstream, it unfortunately doesn't look like there's a suitable replacement for darwin yet.

Historically, stremio-linux-shell has seen a few different rewrites, each using different underlying technologies, so at first we held off on packaging it in nixpkgs. However, since I originally opened this PR, `main` and the tagged releases have been pretty stable.

I based this derivation on [@fxzzi's derivation](https://gitlab.com/fazzi/nixohess/-/blob/63fc6bfe27b99cfc00a4c898dfd6843ed82b6f53/parts/pkgs/packages/stremio-linux-shell-rewrite/package.nix) for an earlier version of stremio-linux-shell.

Closes #437992, #489227

---

For reference, here's the part of the old PR description that used to track the different rewrites of stremio-linux-shell:

Old description
> [!NOTE]
>
> Please don't merge this yet. It seems like upstream hasn't yet decided which technologies they want to use for the Linux client. See below for an overview of the rewrites we've seen so far.
>
> I'll keep this PR a draft until upstream stabilizes and until we've decided how and when to move forward with it. This PR should merely serve as a preliminary implementation for now.
>
> We might also wanna consider updating `stremio` instead of adding a new package.
>
> For context, please read: https://github.com/NixOS/nixpkgs/issues/437992

This PR adds [stremio-linux-shell](https://github.com/Stremio/stremio-linux-shell), the new client for Stremio on Linux.

It currently packages rewrite number **2** on the below list of rewrites that are out there, following tag [`v1.0.0-beta.13`](https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.0-beta.13). I'll try to keep this list updated as upstream continues to work on the app.

1. [gtk4](https://github.com/gtk-rs/gtk4-rs) + [webkitgtk](https://gitlab.gnome.org/World/Rust/webkit6-rs) + [libmpv](https://github.com/mpv-player/mpv/blob/master/DOCS/man/libmpv.rst)
    - Upstream branch: https://github.com/Stremio/stremio-linux-shell/tree/refactor/rewrite
    - Last tracked rev: https://github.com/Stremio/stremio-linux-shell/commit/71f2594396ce4f851572b779e595ce1bd4063267
    - Derivation: See [fazzi/nixohess on GitLab](https://gitlab.com/fazzi/nixohess/-/blob/63fc6bfe27b99cfc00a4c898dfd6843ed82b6f53/parts/pkgs/packages/stremio-linux-shell-rewrite/package.nix) by @fxzzi
2. [winit](https://github.com/rust-windowing/winit) + [glutin](https://github.com/rust-windowing/glutin) with [libmpv](https://github.com/mpv-player/mpv/blob/master/DOCS/man/libmpv.rst) and [CEF](https://github.com/chromiumembedded/cef) **← Currently packaged in this PR**
    - Upstream branch: https://github.com/Stremio/stremio-linux-shell/tree/main
    - Last tracked rev: https://github.com/Stremio/stremio-linux-shell/commit/57bbfdb6d8773bf4976871b2016ab1ce33fdd9f2 (tag `v1.0.0-beta.13`)
    - Derivation: See this PR
3. [gtk4](https://docs.gtk.org/gtk4/) + [libadwaita](https://gnome.pages.gitlab.gnome.org/libadwaita/doc/1.8/) + [CEF](https://github.com/chromiumembedded/cef) + [libmpv](https://github.com/mpv-player/mpv/blob/master/DOCS/man/libmpv.rst)
    - Upstream branch: https://github.com/Stremio/stremio-linux-shell/tree/refactor/gtk4
    - Last tracked rev: https://github.com/Stremio/stremio-linux-shell/commit/a0d8793ab585a4b54ea46ccdd253f47faa711563
    - Derivation: None yet, will update this PR once tagged or merged into `main`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468728
base-commit: 3224dc88dbba890038837b7cddd4f2b58f57e33a
