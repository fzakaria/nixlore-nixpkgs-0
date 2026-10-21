From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: fixes for emulation under Rosetta2
Date: Wed, 21 Oct 2026 17:39:42 +0000
Message-ID: <576729.c6322515319@nixpkgs.nixlore.dev>
In-Reply-To: <576729@nixpkgs.nixlore.dev>
References: <576729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576729#issuecomment-6322515319
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the last two commits, make `meta.platforms` include `aarch64-{linux,darwin}` platforms?

No, Quartus is still `x86_64-linux` only, this PR is only to make it behave properly when run under emulation on `aarch64-linux` systems using `rosetta-linux` (which, fwiw, there is no way to know is being used unless you subvert the Nix sandbox by e.g. checking for the existence of `/run/rosetta` at build time).

Part of the reason these changes are annoying to have as overrides is because you can have two copies of Quartus which are _semantically identical_ (in fact with only [3d5817a](https://github.com/NixOS/nixpkgs/pull/576729/commits/3d5817ae40c4082e8fb836dec6cb2ec318aa241d) they are bit-for-bit identical), but with different hashes.
Even though this does absolutely nothing for running Quartus on a regular x86_64 CPU, gating these changes behind a flag means the same version of Quartus has a different hash depending on the native architecture of the host running it, which is... annoying at best and can outright break build infrastructure at worst.
