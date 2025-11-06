From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olive-editor: fix build
Date: Thu, 06 Nov 2025 20:42:57 +0000
Message-ID: <452190.rc2500795999@nixpkgs.nixlore.dev>
In-Reply-To: <452190.rc2500651456@nixpkgs.nixlore.dev>
References: <452190@nixpkgs.nixlore.dev> <452190.rc2500651456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452190#discussion_r2500795999
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olive-editor/package.nix b/pkgs/by-name/ol/olive-editor/package.nix

Added fix for version format.
Version bump will not fix either of the build problems, even on current `master`:
 - it does not build with unpinned `openimageio` (which is currently `3.1.6.2` over pinned `2.4.15.0`)
 - `KDDockWidgets` submodule points to their fork that had no updates in 2 years

Upstream had no commits since 2024-12-05 and description for that nightly release says:
> This is a rebuild of the master branch from 2024-12-04.
The last code change is from 2023-09-24.

So at best it will get us 2 of non-CI commits after our current `rev`:
https://github.com/olive-editor/olive/compare/2036fffffd0e24b7458e724b9084ae99c9507c64...0.2.0-nightly
https://github.com/olive-editor/olive/commit/8ce00fd97589d53f3e0d2ce1fda60374db381a04
https://github.com/olive-editor/olive/commit/55eedbfce909dfd7df97611a2eea1d1958385f9c
