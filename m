From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 16:16:14 +0000
Message-ID: <441492.c3271408020@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492#issuecomment-3271408020
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d thought about this. My hesitance is that we don’t want all aliases to be in these files, because package sets exist, so there are always going to be inline aliases, so we need a solution for those. Of course handling the common case is nice, too… I suppose as long as we get a way to have CI fail when there are aliases that should be removed *anywhere*, having a script that handles the common case and doing the rest manually is an improvement. So, yes, I think this is an incremental improvement.

I have more fleshed out ideas for how to handle the `mkAlias` stuff after sleeping on it, but I will put those in the other PR, which is *clearly* the best place to be having this discussion, to avoid derailing this.

You will want to adjust/remove/whatever `maintainers/scripts/remove-old-aliases.py`, which we basically don’t run in practice because it likes to break eval and also we don’t warn on most non‐throwing aliases so the deprecation process there kinda sucks.

My biggest nit to pick: let’s key the files on the release they were added, not removed; `pkgs/top-level/aliases-25.11.nix` and so on. That prevents having to think when adding them, which is far more common than dropping them. I’m also not a fan of how you want to add warnings to `aliases.nix` and then migrate them later, but, future work.

Also the comment in `aliases.nix` needs adjusting to give correct advice.

> * Keep throws for two full stable releases. That means a throw added today (in 25.11), will be kept for 26.05 and 26.11 and will be dropped in the 27.05 cycle.

Personally I think one stable release is fine, but I’m not picky. I guess this is the “upgrading from oldstable during the overlapping support window” thing.
