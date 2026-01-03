From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Sat, 03 Jan 2026 14:06:39 +0000
Message-ID: <474920.r3624349128@nixpkgs.nixlore.dev>
In-Reply-To: <474920@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#pullrequestreview-3624349128
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an interesting idea.

I think the most appreciated aspect would be that when new attributes people can use are added, they get "documented" here. That way the logic isn't spread out across like 3 files to figure out which attributes are supported in nixpkgs for the plugins, and how.

Even if one can't directly use this function, for that it would be useful at least.

Sorry it took 4 days after getting pinged, been a bit distracted with something.

I will say though, that while I think this is a good change, this is actually one of the easier parts of wrapping neovim.

The thing you need the nixpkgs wrapper (or another thing like nixCats or mnw or something Im making soon which reimplement it) for, is the remote plugin update thing. You have to run nvim inside the derivation and its crazy.

I think, at the very least, the mnw author would appreciate this change though.

I think overall, if it makes code in nixpkgs cleaner do it, I am not sure how much use it would see outside of it, but people would look at it if they were doing something like this and find it useful documentation of what things a plugin can be in nixpkgs so they know what they might want to match.

---

Slightly off-topic

Personally, IMO the easiest and most impactful QoL change, is adding a `passthru.nvim-grammar-plugin = true` or something to the built grammars from `nvim-treesitter.grammarToPlugin` Because if people want to collate those in an automated way, they currently have to either match on the name, or IFD as far as I am aware.

At the same time, we don't want to collate them automatically within the `nvim-treesitter.withPlugins` thing, because then people sometimes have multiple sources and get stuck with duplicates that got squished and can't be filtered anymore, (however an option for collating them within the nvim wrapper function would be fine, because that would be happening at the end)
