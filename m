From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {skyemu,hawkthorne-journey,pdns-recursor}: drop unused lua input
Date: Wed, 07 Oct 2026 18:50:41 +0000
Message-ID: <570799.c6044609346@nixpkgs.nixlore.dev>
In-Reply-To: <570799@nixpkgs.nixlore.dev>
References: <570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570799#issuecomment-6044609346
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for splitting these out. These three commits are the same changes from #570393 that I compared in https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6027244767, and I rechecked them against this PR's base on x86_64-linux:

- skyemu: identical apart from the self-reference. Upstream always builds its vendored Lua 5.4.7 for RetroAchievements.
- hawkthorne-journey: every file in the `.love` has the same size and CRC. Only the zip order and the timestamps of the `maps/*.lua` files that `tmx2lua` generates differ. Moving `tmx2lua` to `nativeBuildInputs` fits how it's used, and `love` stays in the closure through the wrapper.
- pdns-recursor: still links only LuaJIT. The only `lua-5.2.4` reference was `PKG_CONFIG_PATH` in the embedded configure arguments, so this also drops Lua 5.2 from the runtime closure.
