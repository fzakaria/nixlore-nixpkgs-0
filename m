From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Wed, 23 Sep 2026 11:39:54 +0000
Message-ID: <551961.c5794143323@nixpkgs.nixlore.dev>
In-Reply-To: <551961@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#issuecomment-5794143323
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done.

though we still have to choose what to do with this related to 06kellyjac's concerns about optimizations causing real vulnerabilities. personally, i think this is fine: upstream notes that this seems to be GCC just getting confused about the size of classes, and considers it a non-issue: https://sourceforge.net/p/sevenzip/bugs/2604/ / https://github.com/ip7z/7zip/issues/214. other distros are also electing to ignore this one ([debian](https://salsa.debian.org/debian/7zip/-/blob/master/debian/patches/0008-Use-Wno-error-array-bounds-option-to-some-specific-f.patch?ref_type=heads&pow_referer=https%3A%2F%2Fgithub.com%2F)). all things considered, i think it's generally not a concern that the compiler is going to introduce vulnerabilities (that's a miscompilation and a a far bigger correctness issue), this seems to just be an analysis pass gone wrong, making assumptions that don't hold. if other folks still disagree, please let me know and we can find some other way of handling this :)
