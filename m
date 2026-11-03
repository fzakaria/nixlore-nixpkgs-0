From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Tue, 03 Nov 2026 07:14:01 +0000
Message-ID: <570322.c6597710053@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6597710053
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `markdown`:

It seems that the upstream repo is inactive.  There are  lingering issues and PRs discussing lua compatibility.  We could include patches from there.

But our only consumer of the lua markdown package seems to be ldoc (I checked `pkgs/development/lua-modules/generated-packages.nix` and `pkgs/development/lua-modules/overrides.nix`; ldoc itself is only used by awesome WM and the sile typesetter).  And the ldoc project also noticed the stale and incompatible upstream: https://github.com/lunarmodules/ldoc/issues/437
So we could also wait for the ldoc people to finish their fork and switch to it.  (Hopefully that happens soon enough for the NixOS release)

Or we could mark the consumers as "broken on lua 5.5" to make it easier or clearer for users how to steer clear of the build failure.

What would be the best solution?
