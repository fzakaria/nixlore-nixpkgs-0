From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 17:53:10 +0000
Message-ID: <535735.c4846414106@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4846414106
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> It's also concerning that [NixOS/patchelf#647](https://github.com/NixOS/patchelf/pull/647) was merged before the Nixpkgs PR because [the description suffers from the same attribution issues, and because] from what I've heard patchelf is generally speaking "always somewhat broken" in terms of arithmetics (paddings, offsets), and so Nixpkgs is its actual comprehensive test-suite...

We tried to improve on that front as well (especially the fuzzing one adds tons of memory safety and overflow fixes): 
- https://github.com/NixOS/patchelf/pull/648 
- https://github.com/NixOS/patchelf/pull/651 
- https://github.com/NixOS/patchelf/pull/652

I also came up with a new implementation that does more internal sanity checks and has general memory safety: https://github.com/Mic92/formatelf that we can now compare to.
Doing nixpkgs bump prior to fixing stuff in patchelf sounds odd. Especially for a new feature that doesn't touch anything else. It need to first go through patchelf and if it breaks in nixpkgs, we make a new patchelf release.
