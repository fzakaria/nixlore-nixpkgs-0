From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: add fetchCpan fetcher
Date: Wed, 21 Oct 2026 22:34:36 +0000
Message-ID: <577075.patch.307015f85f79@nixpkgs.nixlore.dev>
In-Reply-To: <577075@nixpkgs.nixlore.dev>
References: <577075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577075/commits/307015f85f7973f3f3f97ef600bbfc305d6b0b6f
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `fetchCpan`, a thin wrapper over `fetchurl` for fetching Perl
distributions from CPAN, following the same pattern as `fetchPypi`.

It constructs the canonical mirror URL automatically from `pname`,
`version`, and `author` (the CPAN author ID), and sets
`meta.identifiers.purlParts` for the CPAN PURL type, producing
identifiers of the form `pkg:cpan/AUTHOR/Dist-Name@version`.

An optional `extension` parameter (default `"tar.gz"`) handles
distributions shipped as `.tgz`. An optional `tarballVersion` parameter
handles the rare case where the tarball filename uses a different version
string than the `version` attribute (e.g. `v${version}`).

All CPAN packages in Nixpkgs that use a standard `mirror://cpan` URL
have been migrated from `fetchurl` to `fetchCpan` (1,895 packages).
Six packages with non-standard CPAN paths retain `fetchurl`.

The `nix-generate-from-cpan.pl` script has been updated to emit
`fetchCpan` for newly generated packages.

Assisted-by: Claude Code (claude-sonnet-4-6)
---
 doc/build-helpers/fetchers.chapter.md         |    68 +
 doc/release-notes/rl-2611.section.md          |     8 +
 maintainers/scripts/nix-generate-from-cpan.pl |    14 +-
 pkgs/build-support/fetchcpan/default.nix      |    43 +
 .../perl-modules/Bio-BigFile/default.nix      |     8 +-
 .../perl-modules/IOCompressBrotli/default.nix |     8 +-
 pkgs/top-level/all-packages.nix               |     2 +
 pkgs/top-level/perl-packages.nix              | 11403 +++++++++++-----
 8 files changed, 7759 insertions(+), 3795 deletions(-)
 create mode 100644 pkgs/build-support/fetchcpan/default.nix

[nixlore: this patch is 854580 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
diff --git a/maintainers/scripts/nix-generate-from-cpan.pl b/maintainers/scripts/nix-generate-from-cpan.pl
diff --git a/pkgs/build-support/fetchcpan/default.nix b/pkgs/build-support/fetchcpan/default.nix
diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/307015f85f7973f3f3f97ef600bbfc305d6b0b6f.patch
