From: "chandler-barlow" <chandler-barlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cbarlow/add cmux
Date: Sun, 03 May 2026 04:22:55 +0000
Message-ID: <515543.c4365379118@nixpkgs.nixlore.dev>
In-Reply-To: <515543@nixpkgs.nixlore.dev>
References: <515543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515543#issuecomment-4365379118
X-GitHub-Login: chandler-barlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The actual package definition you've written looks fine to me. While a source build would be nice, I assume our Swift/xcodebuild limitations as well as the desire for entitlements makes this untenable at the current time.
> 
> However, this package shouldn't be in `pkgs/os-specific/darwin`, it should go in `pkgs/by-name` directly. Having `platforms = lib.platforms.darwin` is enough. You should also update your commit message to be `cmux: init at 0.63.2` and update the PR title to be the same.
> 
> I'll also note that this is one of _many_ wrapper apps around a Ghostty core. It doesn't appear that any other PRs have been put up to add others, so I don't think we have a policy, but I'll just note that they are usually pre-1.0 and immature (this is not a criticism; the libghostty library that these projects rely on is also fairly new as a consumable product). Especially given the scope of these projects (terminal emulators often granted Full Disk Access, plus many — including this one — have bundled browsers, etc.), careful consideration is worthwhile in my opinion.

Hmm this makes sense to me. I think merging a flake into upstream for cmux rather than vending in nixpkgs makes sense for the time being.
