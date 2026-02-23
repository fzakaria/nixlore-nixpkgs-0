From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput: 1.29.2 -> 1.31.1
Date: Mon, 23 Feb 2026 23:18:54 +0000
Message-ID: <493438.r3844055319@nixpkgs.nixlore.dev>
In-Reply-To: <493438@nixpkgs.nixlore.dev>
References: <493438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493438#pullrequestreview-3844055319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream diff](https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.29.2...1.31.0) looks okay at a glance. Notable changes:

- 👍 absolute path patch removal: https://gitlab.freedesktop.org/libinput/libinput/-/commit/32ed3060f9414045d910db9d947148404cf3f721
- 👍 `builddir_lookup` should return the same value – previously ensured by `MESON_BUILD_ROOT` being empty, now by `IS_DEBUG_BUILD` not being set https://gitlab.freedesktop.org/libinput/libinput/-/commit/32ed3060f9414045d910db9d947148404cf3f721
- 🆗 Lua plug-ins will be loaded from `/etc/libinput/plugins` and immutable `${libinput}/lib/libinput/plugins` https://gitlab.freedesktop.org/libinput/libinput/-/commit/d557a649fd3a9fdad053ef7164b0a6f4717b20c2
