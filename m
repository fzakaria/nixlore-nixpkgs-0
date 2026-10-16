From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix wayland support without a GUI
Date: Fri, 16 Oct 2026 09:26:16 +0000
Message-ID: <571887.c6212415679@nixpkgs.nixlore.dev>
In-Reply-To: <571887@nixpkgs.nixlore.dev>
References: <571887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571887#issuecomment-6212415679
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I checked this and I think the current split is right:

- Vim's `configure` looks up `wayland-client` through pkg-config, and `wayland-client.pc` comes from `wayland`, so `wayland` goes in `buildInputs`.
- The only build-time tool is `wayland-scanner`, which `src/auto/wayland/Makefile` runs to generate the data-control protocol code. In nixpkgs that binary lives in the separate `wayland-scanner` package, already in `nativeBuildInputs`; `wayland` has no binaries, only the libraries.

The stdenv manual paragraph you quoted seems to predate the `wayland-scanner` split: today it would say `wayland-scanner` rather than `wayland` for `nativeBuildInputs`.
