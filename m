From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lets use the new `installFonts` hook
Date: Sun, 15 Mar 2026 08:16:29 +0000
Message-ID: <495640.c4062537838@nixpkgs.nixlore.dev>
In-Reply-To: <495640@nixpkgs.nixlore.dev>
References: <495640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495640#issuecomment-4062537838
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I Noticed an issue on the tracking list it includes `pkgs/build-support/setup-hooks/install-fonts.sh` which is the installFonts hook itself.

Here is the grep command to fix this: `grep -r "$out/share/fonts" pkgs --exclude=install-fonts.sh --files-with-matches | sort` You also added an `a` in front of `pkgs` so it doesn't work: `apkgs`. Even this has issue like picking up `$out` instead picks up `${pkg}/share/fonts`
