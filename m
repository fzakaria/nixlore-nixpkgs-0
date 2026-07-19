From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidianPlugins & obsidianThemes: init
Date: Sun, 19 Jul 2026 12:57:14 +0000
Message-ID: <512118.c5015799427@nixpkgs.nixlore.dev>
In-Reply-To: <512118@nixpkgs.nixlore.dev>
References: <512118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512118#issuecomment-5015799427
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I install Obsidian from nixpkgs.
> 
> yes, but you add plugins through a means external to nixpkgs, and the infrastructure proposed here provides no way to provide an obsidian with plugins (something similar to `vscode-with-extensions`), home-manager (or a different project) will always be needed. if we add plugins here we should also add a way to use them without needing external libraries imo, and i have no clue how that could be reasonably achieved. sorry for wording that vaguely. i don't have that much free time due to exams these days, so i just proofread my messages once before sending.

I see what you mean, installing these extensions alongside Obsidian without using Home Manager, you would not get an Obsidian _with those plugins._ That _is_ probably something which should be fixed. @karaolidis how do you feel about adding a `withPlugins` (like Python's `withPackages`) which would create an Obsidian with the relevant plugins installed as part of the base configuration, which could then be extended in individual vaults, all without HM? Is that something you'd be OK with adding?
 
> > Finally, considering how many packages are added to nixpkgs with no justification, I feel like having to provide justification for Obsidian plugins specifically is strange.
> 
> but wouldn't we want to improve on the quality of software here at some point? i've seen people criticizing package addition on the basis that there won't be a sufficient user base and that they're a considerable maintenance overhead. the status quo being bad does not imply that we must keep feeding into it.

I don't feel like adding Obsidian plugins (with the caveat above about making them compose with `pkgs.obsidian` nicely first) would reduce the quality of the software here. I think it's a pretty safe bet that Obsidian has a bigger user base than 50% of the packages added in the last year, and plugins are pretty much a must for an optimal Obsidian experience.

> that's just my opinion though, i don't really care much at the end of the day since i currently don't have to pay the infrastructure bill; i just want to raise some concerns that i think need to be properly addressed. i think wishing for high-quality software and the fact that nixpkgs can't keep growing indefinitely is pretty uncontested.

Fair enough. I would be willing to maintain the plugins I use, and I suspect @karaolidis feels the same about the ones they use.
