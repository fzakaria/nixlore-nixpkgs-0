From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim dont wrap lua path
Date: Fri, 20 Mar 2026 15:26:02 +0000
Message-ID: <500416.c4099038035@nixpkgs.nixlore.dev>
In-Reply-To: <500416@nixpkgs.nixlore.dev>
References: <500416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500416#issuecomment-4099038035
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a release note regarding `--cmd` vs `-c`. I am a bit annoyed to lose that though I dont think it's much of an issue in the context of nixpkgs, as transitive lua deps concern a few plugins and probably not many users run `nvim --cmd`. Ideally we can restore this before 26.05 by maybe making `wrap` an enum instead of a boolean or add yet a new wrapper `wrapNeovimNoInitLua` or something ?

We may need to think of a UX that can
- ignore user's init.lua
- wrap the generated and user config 
- wrap nothing 

Not sure if those should live in nixpkgs or in documentation. The latter is more flexible, especially in the design phase. I believe the wrapper already expose enough to support those 3 scenarri by the user (and possibly others).
