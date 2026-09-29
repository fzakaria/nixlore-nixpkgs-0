From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 29 Sep 2026 08:26:56 +0000
Message-ID: <535735.c5886521359@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-5886521359
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this has been mentioned here or if you're already aware, but I think this is currently affected by [NixOS/patchelf#593](https://github.com/NixOS/patchelf/issues/593).
> 
> I tried bootstrapping a system, but ran into that issue. It could probably be worked around temporarily by disabling the ld cache step on that GHC bootstrap binary, but I worry about further breakage. I think what is happening (at a very high level) is that patchelf is a bit fragile and lacks idempotence in some cases, so when adding the ld cache hook here changes some packages' fixup sequences from [patchelf -> strip] to [patchelf -> strip -> patchelf], the ELF structures can get corrupted. If my understanding is correct, I think there are numerous situations where this can arise, so it's probably best to resolve that issue in patchelf.
> 
> I'll echo the request for a Hydra build on this branch - I think that would save testers here a lot of time + CPU cycles collectively, and make issues like this a bit more discoverable. I'm eager to see the stat storm issue finally resolved and would be happy to help with testing.

Fix in https://github.com/NixOS/patchelf/pull/667, PR at https://github.com/NixOS/nixpkgs/pull/569010
