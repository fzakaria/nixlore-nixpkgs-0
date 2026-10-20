From: "mmknisali" <mmknisali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] spotlight: init at 0.4.0
Date: Tue, 20 Oct 2026 12:56:26 +0000
Message-ID: <576391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576391
X-GitHub-Login: mmknisali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotlight is a keyboard-first native Linux productivity launcher that searches
applications, files, clipboard history, snippets, notes, and runs commands and
developer workflows.

The package builds the GTK 4 application from the upstream repository with the
vendored cargo hash, wraps it with the GSettings schemas, the pixbuf loaders
needed for the WebP image tools, and the helper programs it calls at runtime,
and installs the icon, the desktop entry, the extension catalog, and the
licenses.

### Verification

- `nix-build -A spotlight` builds and the upstream test suite passes inside the
  build sandbox (77 passed, 0 failed, 18 ignored).
- The `passthru.tests.smoke` test checks the wrapper and validates the
  generated desktop entry.
- The package file is `nixfmt` clean, passes `nixf-diagnose`, the maintainer
  entry satisfies `keep-sorted`, and `ci/nixpkgs-vet.sh` validates the
  by-name structure and the `strictDeps` and `__structuredAttrs` ratchets.

### Source

The package tracks upstream commit `8f47baa`, which includes
[danny19862025/spotlight#1](https://github.com/danny19862025/spotlight/pull/1)
(the search fix and the Linux portability fixes this package relies on).
Upstream has not published a release tag yet, so the source is pinned to that
commit; it should be switched to the `v0.4.0` tag once it exists.

### Optional external tools

The launcher calls a number of optional programs at runtime. `python3`,
`curl`, `ripgrep` and `xdg-utils` are part of the package, while the rest
(`pactl`, `ffmpeg`, `vips`, `zbarimg`, `pdftotext`, `tesseract`, `gpg`,
`nmcli`, `keepassxc-cli` and friends) stay optional and only enable the
features that use them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576391
base-commit: 5f239bb3ce14be4f7c8e91962348df827900a7fe
