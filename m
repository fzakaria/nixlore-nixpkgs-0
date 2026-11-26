From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: 0-unstable-2025-06-25 -> 2025-09-27
Date: Thu, 26 Nov 2026 08:38:51 +0000
Message-ID: <584981.c7186848645@nixpkgs.nixlore.dev>
In-Reply-To: <584981@nixpkgs.nixlore.dev>
References: <584981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584981#issuecomment-7186848645
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I should've noted I didn't see servers in the ND re-release, original/Quad Damage was fine. Was it broken in any other way? It seemed fine in random deathmatch servers with that diff.
> 
> I just built your latest push and it's all good. I don't play with fteqw, so I didn't recognize what was wrong before.

Yeah I was having issues in the original release I have from Steam (running just `nix run ".#fteqw"` in the branch, inside the nixpkgs directory and it just finding the Steam installation on its own). I didn't test it with my GOG Quake installation before implementing the fix, but considering the other features FTEQW ships with (such as mod management and content management via fte.triptohell.info), it was important to ensure the GnuTLS library was linked in.

When building the derivation, CMake complained about missing dependencies (libtasn1 and libidn2) for GnuTLS, so those were added back which resolved the issue.
