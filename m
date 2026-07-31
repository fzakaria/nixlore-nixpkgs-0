From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Fri, 31 Jul 2026 17:00:31 +0000
Message-ID: <541813.c5145445692@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5145445692
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build go plugins suddenly, the go builder isn't calling the preInstall hook. Moved to draft to prevent merge while I sort that out. Unclear what has changed.

--Edit--

I'm genuinely baffled. the `installPhase` hook was overriding the `installPhase` everywhere which prevented go mod (which is a lib mkExtendDerivation inside of the buildGoModule's mkExtendDerivation) from installing correctly. I don't understand how it ever worked. The new method is more robust but less clean. 

1. `navidrome.passthru.tests` passing
2. `nix-build -A pkgsCross.wasi32.navidromeModules` successfully builds all plugins
3. personal navidrome build succeeded.
