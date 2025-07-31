From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cemu-ti: linker error on aarch64-darwin
Date: Thu, 31 Jul 2025 03:03:48 +0000
Message-ID: <429216.c3138410600@nixpkgs.nixlore.dev>
In-Reply-To: <429216@nixpkgs.nixlore.dev>
References: <429216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429216#issuecomment-3138410600
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the `cannot link against a main executable` message and the fact that the `cemu-ti` package uses `wrapQtAppsHook`, my guess is that it's the same problem #396295 was running into: `wrapQtAppsHook` is misidentifying libraries inside the `.app` as executables, and replacing them with its own wrapper executables, which keeps them from loading properly. Workaround is to [set `dontWrapQtApps` and manually `wrapQtApp` just the actual program](https://nixos.org/manual/nixpkgs/stable/#qt-runtime-dependencies), at least on macOS/Darwin. I'll look at trying to put a PR together for this.

**Edit**: That's odd… I can't seem to reproduce this on my (`x86_64-darwin`) machine - either with `nix-build -A cemu-ti` in a checked-out `master` with `meta.broken` edited out, or using your `NIXPKGS_ALLOW_BROKEN=1 NIXPKGS_ALLOW_UNSUPPORTED_PACKAGE=1 nix build 'github:nixos/nixpkgs/nixpkgs-unstable#cemu-ti' --impure`. None of the libraries are getting incorrectly wrapped, and the program starts fine - _and I don't know why_.
