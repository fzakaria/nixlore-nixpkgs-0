From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: store pinned metadata.json as plain text
Date: Wed, 09 Dec 2026 16:23:24 +0000
Message-ID: <599905.patch.d98d681a14c3@nixpkgs.nixlore.dev>
In-Reply-To: <599905@nixpkgs.nixlore.dev>
References: <599905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599905/commits/d98d681a14c32cc5395884e9b92c505f2942aaf3
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, extensions.json would base64-encode the metadata.json
contents, which ended up bloating the nixpkgs tarball as base64 encoding
reduces the amount of duplication in the file.

Instead, write the metadata.json's file content using `printf` and
`escapeShellArg`. The content stays the same, but it's now in a format
more amenable to compression.

Assisted-by: Claude Opus 5.5
---
 .../gnome/extensions/buildGnomeExtension.nix  |    4 +-
 .../desktops/gnome/extensions/extensions.json | 6740 ++++++++---------
 .../gnome/extensions/update-extensions.py     |   41 +-
 3 files changed, 3390 insertions(+), 3395 deletions(-)

[nixlore: this patch is 6501063 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/d98d681a14c32cc5395884e9b92c505f2942aaf3.patch
