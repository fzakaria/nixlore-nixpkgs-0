From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add transitive dependencies to check environment
Date: Thu, 30 Jul 2026 07:12:51 +0000
Message-ID: <545516.c5127776213@nixpkgs.nixlore.dev>
In-Reply-To: <545516@nixpkgs.nixlore.dev>
References: <545516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545516#issuecomment-5127776213
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, sorry I was busy past few days.

After @teto's comment, I tried fixing transitive `requiredLuaModules` and realized instead of doing two overlapping PRs, it would be better to fix both issues in this PR. Sorry for doing this after the existing approvals.

The check environment now recursively resolves `dependencies` and `checkInputs` (same way as previous PR version) into `checkDependencies`. It then uses `neovimUtils.makeVimPackageInfo` to also collect `requiredLuaModules` from the complete `checkDependencies` for `LUA_PATH` and `LUA_CPATH`.

I also removed the `vimPlugin` filter over `checkInputs`, so that non-Vim lua packages are included in `neovimUtils.makeVimPackageInfo`. This may duplicate some Neovim rtp entries, but is harmless as discussed previously.

Also slightly changed the wording in `neovim.section.md` to mention `requiredLuaModules` is transitive. 

I tested this by removing the Plenary workarounds from `run-nvim` and `codecompanion-history-nvim`, both packages build.

This PR now closes both #394939 and #352742
