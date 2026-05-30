From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:17:28 +0000
Message-ID: <461881.r4395621436@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#pullrequestreview-4395621436
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin currently fails to *evaluate* (so CI reports 0 darwin rebuilds): `kdePackages.qtwayland` and `qtwayland`+`qt6ct` have `badPlatforms = darwin`, and referencing them as unconditional inputs makes the whole derivation refuse to eval on darwin. Verified locally that these suggestions make both `polymc-unwrapped` and `polymc` eval cleanly on `{x86_64,aarch64}-darwin` (eval-only — I can't build darwin). The darwin `cmakeFlags` mirror `prismlauncher` for build viability and should be build-tested by someone with hardware.
