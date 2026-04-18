From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] google-fonts: split into individual font packages
Date: Sat, 18 Apr 2026 10:27:19 +0000
Message-ID: <511127.patch.3bfde9c084bc@nixpkgs.nixlore.dev>
In-Reply-To: <511127@nixpkgs.nixlore.dev>
References: <511127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511127/commits/3bfde9c084bcb6f1d6f48eb881b27a0919c6f457
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has several advantages:

- More accurate metadata
- Catches invalid font names at evaluation time
- Autocomplete support in a few places
- Better visibility on https://search.nixos.org

`google-fonts-full` was added as a convenience package that provides all
fonts in one package.

This work is inspired by the current packaging of `nerd-fonts`, which
underwent a similar split in #354543.
---
 doc/release-notes/rl-2611.section.md          |     2 +
 pkgs/by-name/go/google-fonts-full/collect.py  |   142 +
 pkgs/by-name/go/google-fonts-full/fonts.json  | 16010 ++++++++++++++++
 pkgs/by-name/go/google-fonts-full/package.nix |   178 +
 pkgs/by-name/go/google-fonts/package.nix      |    83 -
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 16334 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/go/google-fonts-full/collect.py
 create mode 100644 pkgs/by-name/go/google-fonts-full/fonts.json
 create mode 100644 pkgs/by-name/go/google-fonts-full/package.nix
 delete mode 100644 pkgs/by-name/go/google-fonts/package.nix

[nixlore: this patch is 390944 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
diff --git a/pkgs/by-name/go/google-fonts-full/collect.py b/pkgs/by-name/go/google-fonts-full/collect.py
diff --git a/pkgs/by-name/go/google-fonts-full/fonts.json b/pkgs/by-name/go/google-fonts-full/fonts.json
diff --git a/pkgs/by-name/go/google-fonts-full/package.nix b/pkgs/by-name/go/google-fonts-full/package.nix
diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3bfde9c084bcb6f1d6f48eb881b27a0919c6f457.patch
