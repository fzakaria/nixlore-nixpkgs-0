From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix wayland support without a GUI
Date: Thu, 15 Oct 2026 21:47:28 +0000
Message-ID: <571887.c6202967694@nixpkgs.nixlore.dev>
In-Reply-To: <571887@nixpkgs.nixlore.dev>
References: <571887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571887#issuecomment-6202967694
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I think the split is right as it is. In nixpkgs `wayland` is built with `-Dscanner=false`, as `wayland-scanner` is a separate derivation, so the manual's advice to add `wayland` to `nativeBuildInputs` predates that split. Vim ships only the protocol XML files, and `src/auto/wayland/Makefile` runs `wayland-scanner` from `PATH` at build time with no pkg-config lookup, so `nativeBuildInputs` is enough for it. `wayland` is only needed for linking `libwayland-client`, so it belongs in `buildInputs`.

Disclosure: drafted with Claude Code (claude-opus-5-5); I checked it against the sources.
