From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Tue, 27 Jan 2026 07:22:59 +0000
Message-ID: <483584.c3803535265@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3803535265
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, have had very little free time recently. The root issue here is that our bootstrap swift compiler crashes while building the Basic module as you can see in the log in https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3796701053 as well as on Hydra. The warning visible in the original comment isn't a hard error, it's just that the compiler crash gets buried a bit back in the log.

I did glance at the diff between the last working and current nixpkgs rev and nothing immediate jumped out at me as the cause of this crash. As discussed in [the 5.8 -> 5.10 PR](https://github.com/NixOS/nixpkgs/pull/447292), our current Swift derivation is not in a great state (e.g. we build libcxx, LLVM, Swift (including bootstrap Swift), and the concurrency backdeploy in the same derivation, which means it a) takes a long time to build; b) must rebuild a lot even if those components worked) and won't really support the extra bootstrap stage necessary for Swift 6/Swift in Swift (e.g. swift-syntax, macros), so it's essentially been in a so-called "maintenance mode" where I've just been trying to keep it building and not attempting upgrades/reworks/new features. I'm hopeful that @reckenrode's upcoming Swift 6 PR will soon magically solve all of these problems :). If my understanding of how far off that is is incorrect, I'll bump this issue up on my list of priorities, but any Swift issue takes a while to track down given our current package and this one seems like it will be extra annoying.
