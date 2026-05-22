From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Fri, 22 May 2026 14:27:27 +0000
Message-ID: <520383.c4519579591@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4519579591
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi Given niklaskorz's point that WSL2 is indistinguishable from x86_64-linux at build time, the only current option would be per-platform package splits — bun-wsl, opencode-wsl, etc. This is the wrong abstraction layer. Every Bun-dependent package would need its own WSL2 variant, which doesn't scale. Something upstream (Nix platform detection, or WSL2 kernel compatibility) needs to change instead. Opened an issue here: https://github.com/NixOS/nixpkgs/issues/523027
