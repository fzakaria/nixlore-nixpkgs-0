From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: language packs don't enable on 149
Date: Tue, 29 Sep 2026 19:36:12 +0000
Message-ID: <509190.c5897279105@nixpkgs.nixlore.dev>
In-Reply-To: <509190@nixpkgs.nixlore.dev>
References: <509190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509190#issuecomment-5897279105
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing i've noticed in the [Gentoo recipe](https://codeberg.org/librewolf/gentoo/src/commit/215c3d1c9199a003a474a36bbe9d02350631ddf3/www-client/librewolf/librewolf-156.0.1_p1.ebuild#L1134-L1152) for Librewolf is that they evoke `mach package-multi-locale` when locales are selected, however, the Nixpkgs builder [hardcodes](https://github.com/NixOS/nixpkgs/blob/bbda8aaec68ea2bf51e67d1b0979cc5d7595248c/pkgs/build-support/build-mozilla-mach/default.nix#L610) `mach package`, so i wonder if it's feasible to alter only that line alone (or, preferably, move it to the wrapper, i hope they don't get compiled into the binary and switching them doesn't make the whole thing to be rebuilt)
