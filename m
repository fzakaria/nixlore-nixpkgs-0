From: "eternasuno" <eternasuno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obscura: add aarch64-darwin and x86_64-darwin support
Date: Sat, 22 Aug 2026 01:02:52 +0000
Message-ID: <555031.c5376938362@nixpkgs.nixlore.dev>
In-Reply-To: <555031@nixpkgs.nixlore.dev>
References: <555031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555031#issuecomment-5376938362
X-GitHub-Login: eternasuno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for working on this! I tested the PR locally on my machine (**MacBook Air M1**, aarch64-darwin) — `nix build` succeeds, and `obscura fetch`, stealth mode, and the MCP server (both stdio and HTTP) all work without issues. It is great to have the nixpkgs package finally usable on Apple Silicon.

One thing I noticed: since the package is built from source without any cargo features, the `--screenshot` command errors out with *"requires a build with the render feature"*. That is a pre-existing limitation on Linux too, but I was wondering — since the official upstream binaries do include rendering, would it make sense to add the `render` feature (e.g. via `cargoBuildFlags = [ "--features" "render" ]`) to the nixpkgs package? Or alternatively, provide two packages (e.g. a lightweight one and a `render`-enabled one) so users can choose?

No rush at all — just wanted to raise it while you are already working on this package. Happy to test again if you make any changes.
