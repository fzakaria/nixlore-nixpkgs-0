From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Sat, 25 Jul 2026 18:49:35 +0000
Message-ID: <545516.r4779944669@nixpkgs.nixlore.dev>
In-Reply-To: <545516@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#pullrequestreview-4779944669
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `aarch64-darwin` against `5d7ea01` to verify mechanism works, I dropped `plenary-nvim` from `codecompanion-history-nvim`'s `dependencies` and it fails on `5d7ea01^`, passes here.

While you're in there: `run-nvim`'s `plenary-nvim` `checkInput` is commented `# Issue: .../394939`, but it's still needed after this PR, it's the transitive `requiredLuaModules` case you flagged as unfixed. Worth repointing that comment at #352742 before #394939 gets closed, or the next person deletes it.

`neovim.section.md` §`neovimRequireCheck` doesn't mention `checkInputs` or transitive deps at all, worth a line so these workarounds don't accumulate again.
