From: "x-delfino" <x-delfino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghostty-bin: fails to launch on aarch64-darwin with code signature invalid since 1.3.0
Date: Thu, 19 Mar 2026 13:45:22 +0000
Message-ID: <501200.c4090245775@nixpkgs.nixlore.dev>
In-Reply-To: <501200@nixpkgs.nixlore.dev>
References: <501200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501200#issuecomment-4090245775
X-GitHub-Login: x-delfino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to reproduce it a couple of times. I think it's related Ghostty's built in update mechanism not playing well with nix. If I:
- downgrade Ghostty to 1.3.0 with overlay
- run Ghostty's auto update (bringing us up to 1.3.1)
- rerun darwin-rebuild (bringing us back to 1.3.0)
- upgrade Ghostty back up to 1.3.1 by removing overlay

then I'm able to trigger this error. I reckon im doing some unnecessary steps here though

I can still launch it fine if I run the inner binary (Ghostty.App/Contents/MacOS/ghostty) when we're in this broken state
If I make a copy of the Ghostty.App bundle, the copy runs fine

I don't think the self update functionality would work nicely with the nix store anyway so should probably be disabled? not sure exactly what's causing it and why a copy works fine though
