From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Mon, 25 May 2026 20:42:39 +0000
Message-ID: <523736.c4537114845@nixpkgs.nixlore.dev>
In-Reply-To: <523736@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#issuecomment-4537114845
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this doesn't cover all our generated Lua packages yet.
We still have the following `license.fullName` attributes in the generated luarocks package set:

- `"MIT/X11"`
- `"GPLv3+ and other free licenses"`
- `"Public domain"`
- `"LGPL"` - I guess this one is tricky, because we don't know which GPL version`
- `"BSD"` - ditto (which version?)
- `"MIT/X license"` - dual licensed, I guess. Perhaps we should pick one?
- `"UNKNOWN"` - Should probably default to `lib.licenses.unfree`?
