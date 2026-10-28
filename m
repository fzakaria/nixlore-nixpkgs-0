From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 19:57:27 +0000
Message-ID: <565635.c6479154916@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6479154916
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: Nothing has really changed, I still think this PR is good, I just understand the current state better now.

So I've come to a little bit of a realization about why the derivation currently is as it is. Keeping in mind that make.bash compiles two toolchains, one for build and one for host, what I hadn't considered is that the CC_FOR_TARGET paths are embedded into both the build and host toolchain. When we're building go with a different targetPlatform, we then keep only the binaries built for host, with those paths still embedded. Therefore, the toolchain has the proper default CC configured out of the box for that specific targetPlatform, which I think was the original intent behind the current derivation. By making these changes we lose that property.

*However*, I would argue that that change will hardly ever affect actual users. It wouldn't affect cross-compiling buildGoModule, because that would provide the correct CC for cross-compiling anyway. It wouldn't affect users just using `go` itself, because that wouldn't be cross-compiled and therefore wouldn't have the paths embedded. The only way I can think of would be for them to add `pkgsCross.aarch64-multiplatform.<random buildGoModule package>.go` to nativeBuildInputs, which would then give them a Go with the appropriate targetPlatform and the compiler embedded. I think it's reasonably unlikely that that isn't occurring out in the wild, and AIUI that would just regress to an error saying that gcc wasn't found, so it's an easy-to-troubleshoot failure.

Shoot... does that make this a technically breaking change? This and the follow ups are a great simplification, it would be annoying to have to keep it around for 26.11. But regardless, the price of this very minor change is that you can use the same toolchain to compile everywhere with buildGoModule, which is very worth it IMO.
