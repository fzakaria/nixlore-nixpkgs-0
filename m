From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 09:37:03 +0000
Message-ID: <483150.c3798661299@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3798661299
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Circular reasoning are giving me headaches :) could you clarify a bit more please?

I'll try. :) It's not circular reasoning, it's that "nix review" checks all reverse dependencies and librelane fails if not *both* fixes are there. So both PR (or-tools, magic-vlsi) will always fail in "nix review" because librelane fails.
 
> You're saying that this PR should be the first to be merged, but it might fail because of missing `magic-vlsi` fix from #483019.
> 
> Then, in #483019, you're writing: `Nix review might fail because of the missing or-tools fix.`
> 
> IMO, if those patches are meant to be merged **TOGETHER**, **AT THE SAME TIME**, then only 1 PR must be opened, not 2.

That's exactly what I was doing by rebasing or-tools-fix on top of magic-vlsi-fix.
