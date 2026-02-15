From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Sun, 15 Feb 2026 14:51:38 +0000
Message-ID: <487390.c3904601980@nixpkgs.nixlore.dev>
In-Reply-To: <487390@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#issuecomment-3904601980
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I will mark this PR as draft in the meantime.

ty I should have done so. Putting it out of draft since I've fixed the issues in the HM PR. It took me more time than I wanted but it's an iterative progress as we try not to break configs.
I would like to merge this,

I've suffered from (my) poor naming choice in the wrapper variables, so some notes for possible naming improvements:
- why do I need precise "neovim" in `neovimRcContent'` when we are in the neovim wrapper
- we have `luaRcContent = rcContent` different from the passed wrapper `luaRcContent` (which might be voluntary because I wanted users to be able to chain their config via `neovim.overrideAttrs(oa: { plugins = .. }).overrideAttrs(oa: { plugins = oa.plugins ++ [ .. ]}).overrideAttrs({ withRuby = false;})`such that you dont need to know your full config in advance.
- in my experience, what I am interested in the exposed variables is: "user" or "generated", "lua" or "viml" so naming should reflect that.
