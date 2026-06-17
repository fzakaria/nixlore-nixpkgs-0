From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libayatana-common: 0.9.11 -> 0.9.13
Date: Wed, 17 Jun 2026 00:04:20 +0000
Message-ID: <532139.c4724698169@nixpkgs.nixlore.dev>
In-Reply-To: <532139@nixpkgs.nixlore.dev>
References: <532139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532139#issuecomment-4724698169
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A question to @NixOS/gnome maybe:

The main change in this bump is https://github.com/AyatanaIndicators/libayatana-common/commit/793ca2b2bfe58cd1e23f67a3ffe3e50952614b5c, a move of the GI files from `gir-1.0` and `girepository-1.0` to `gir-1.2` and `girepository-1.2` respectively.

It looks to me like our setup hook for `gobject-introspection` that sets up envvars for `wrapGAppsHook*` only considers `*-1.0` directories though: https://github.com/NixOS/nixpkgs/blob/b40e1db3adfd29b71e8eab71ac82e80bffc77a60/pkgs/development/libraries/gobject-introspection/setup-hook.sh

Building i.e. `ayatana-indicator-sound` with this bump and looking at `libexec/ayatana-indicator-sound/ayatana-indicator-sound-service` no longer shows `libayatana-common` in the `--prefix 'GI_TYPELIB_PATH' ':'` line.

Does this require a change to the setup hook / GI things in general, or is the setup hook only required for 1.0 things?

Edit: Kay, upstream reverted that and tagged a new release. Guess that was an error on their part.
