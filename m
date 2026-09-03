From: "stasadev" <stasadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.25.3 -> 1.25.4
Date: Thu, 03 Sep 2026 09:37:40 +0000
Message-ID: <559205.c5523714647@nixpkgs.nixlore.dev>
In-Reply-To: <559205@nixpkgs.nixlore.dev>
References: <559205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559205#issuecomment-5523714647
X-GitHub-Login: stasadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why a patch release introduces such a breaking change.

@mcnesium, that's a fair point. We don't strictly follow SemVer for build requirements, but I understand why this was unexpected. I'll start calling out Go version bumps in the release notes, and I'll also consider delaying them when possible to avoid surprising downstream packagers.

Since DDEV ships prebuilt binaries, this didn't affect the supported installation path. The Nix package builds from source, so it needs to update the Go toolchain when `go.mod` requires a newer version.
