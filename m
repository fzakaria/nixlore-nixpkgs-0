From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 7.2 -> 7.3
Date: Sun, 19 Jul 2026 06:02:01 +0000
Message-ID: <495978.c5014635718@nixpkgs.nixlore.dev>
In-Reply-To: <495978@nixpkgs.nixlore.dev>
References: <495978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495978#issuecomment-5014635718
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seems to fail `texinfoInteractive`:
```
$ nix build --impure --no-link github:NixOS/nixpkgs/pull/495978/head#texinfoInteractive -L
...
texinfo-interactive> applying patch /nix/store/d5rv3mj5c2bdjyap37kgn26ccmz893xs-fix-test-suite-failures-with-perl-5.42.patch
texinfo-interactive> can't find file to patch at input line 17
texinfo-interactive> Perhaps you used the wrong -p or --strip option?
texinfo-interactive> The text leading up to this was:
texinfo-interactive> --------------------------
texinfo-interactive> |>From 1af3c9b91625e4d115ea979c45a75752b872c10f Mon Sep 17 00:00:00 2001
texinfo-interactive> |From: Niko Tyni <ntyni@debian.org>
texinfo-interactive> |Date: Sat, 13 Sep 2025 08:57:55 +0100
texinfo-interactive> |Subject: [PATCH] Fix test suite failures with Perl 5.42
texinfo-interactive> |
texinfo-interactive> |The precedence issues here were flagged by new diagnostics in Perl 5.42,
texinfo-interactive> |and the resulting warnings caused test failures.
texinfo-interactive> |---
texinfo-interactive> | tp/Texinfo/Convert/Converter.pm | 2 +-
texinfo-interactive> | tp/Texinfo/Convert/LaTeX.pm     | 2 +-
texinfo-interactive> | 2 files changed, 2 insertions(+), 2 deletions(-)
texinfo-interactive> |
texinfo-interactive> |diff --git a/tp/Texinfo/Convert/Converter.pm b/tp/Texinfo/Convert/Converter.pm
texinfo-interactive> |index 5e14a9e..89e623b 100644
texinfo-interactive> |--- a/tp/Texinfo/Convert/Converter.pm
texinfo-interactive> |+++ b/tp/Texinfo/Convert/Converter.pm
texinfo-interactive> --------------------------
texinfo-interactive> File to patch:
texinfo-interactive> Skip this patch? [y]
texinfo-interactive> Skipping patch.
texinfo-interactive> 1 out of 1 hunk ignored
texinfo-interactive> can't find file to patch at input line 30
texinfo-interactive> Perhaps you used the wrong -p or --strip option?
texinfo-interactive> The text leading up to this was:
texinfo-interactive> --------------------------
texinfo-interactive> |diff --git a/tp/Texinfo/Convert/LaTeX.pm b/tp/Texinfo/Convert/LaTeX.pm
texinfo-interactive> |index ae947d1..f4ba076 100644
texinfo-interactive> |--- a/tp/Texinfo/Convert/LaTeX.pm
texinfo-interactive> |+++ b/tp/Texinfo/Convert/LaTeX.pm
texinfo-interactive> --------------------------
texinfo-interactive> File to patch:
texinfo-interactive> Skip this patch? [y]
texinfo-interactive> Skipping patch.
texinfo-interactive> 1 out of 1 hunk ignored
```
