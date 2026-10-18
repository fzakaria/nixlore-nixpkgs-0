From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.cqueues: install for the selected Lua interpreter
Date: Sun, 18 Oct 2026 11:51:41 +0000
Message-ID: <574857.c6249579009@nixpkgs.nixlore.dev>
In-Reply-To: <574857@nixpkgs.nixlore.dev>
References: <574857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574857#issuecomment-6249579009
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the explanations. This clears a few things for me:
- it is the first package I see that uploads a rockspec per lua version, so I had not that in mind. Which means luarocks-nix might have to generate a nix code that fetches different rockspecs depending on version. To my knowledge it's the only package so probably not worth it just for this purpose. There is a related need though as  in luarocks-packages.csv, we sometimes set `luaversion` but we could modify the updater/luarocks-nix to autodiscover what lua version is supported. 
- didnt know about install_target either (I dont know much :'( ). 


> For regress, make check exists, but it rebuilds for every Lua version and includes tests that look network-dependent. Could I take it as a follow-up? I'd like to try running the offline tests against the installed module in passthru.tests.

Of course, I did not mean to do it in this PR, especially as you've done so much already in the lua ecosystem. I just like to publicize what as a maintainer would like to see so potential contributors reading this can work a patch with the idea that it could get merged.
Splitting the testsuite between network dependent and sandbox-capable ones is where talking to maintainer could be mutually interesting (busted accepts tags for tests, e,g, "network-needed" tag).

Feel free to merge.
