From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: add pyprojectVersionPatchHook
Date: Sun, 26 Jul 2026 19:44:51 +0000
Message-ID: <545442.c5085095634@nixpkgs.nixlore.dev>
In-Reply-To: <545442@nixpkgs.nixlore.dev>
References: <545442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545442#issuecomment-5085095634
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It means that I misread the symbols. "❌ → ✅ · 2 packages" doesn't make a lot of sense if you don't notice the tiny arrow.

Oh! I'm sorry about that; I suppose that symbol might not render very clearly in some fonts. Would you be willing to post a screenshot of what it looks like for you?

https://github.com/user-attachments/assets/7ff57478-7a51-49cc-bc5d-ac56754da8fc

Perhaps I need to choose a different symbol for this, or just go back to doing what nixpkgs-review does and restate what the symbols mean in words for each category.

> The odd thing is that `python314Packages.tinygrad` worked for you but failed for me seemingly due to numeric precision differences. I wonder what `npb` is doing differently?

I agree, that is odd. I _think_ this has nothing to do with `npb`, though; I did my best to double-check, and according to the info from my `npb` report and your nixpkgs-review report, I believe we're both building the exact same derivation, which is just the same as what one gets from your branch head:
```
$ nix-instantiate -A python314Packages.tinygrad
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/3a9knpw86ir0vzvj4j297pncq6gmpdy7-python3.14-tinygrad-0.13.0.drv
```
Let me know if your derivation path differs.

I tried rebuilding that specific test just by itself a couple thousand times, and I was unable to reproduce the failure. The input _is_ nondeterministic though (at the very least, the PRNG seed appears to be sourced from the current time), so I guess it's _possible_ you just got really unlucky? I'm really not sure though.

> P.S. If `npb` is your program, I'd align the icons with what `nixpkgs-review` uses

I've done my best to do that as much as possible: I use the same three symbols ✅❌⏩ that nixpkgs-review uses, and use the three other symbols 🚫❔➖ to distinguish cases that nixpkgs-review does not distinguish between, since I believe those distinctions to be useful. But do you specifically mean that you'd suggest that I collapse ❌ and 🚫 into just ❌? I think that could be reasonable, I've considered it before.

> and annotate with "(dependency $name failed)' etc.

That seems like a good idea! I'll see if I can come up with a good way to display that (since the blocker could differ for before vs after, or it may be a derivation that can't even be reached from any Nixpkgs attr path).
