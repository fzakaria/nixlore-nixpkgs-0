From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Tue, 28 Jul 2026 16:57:45 +0000
Message-ID: <541813.c5107199242@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5107199242
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth could you check this out and see if it's trending in the direction you had planned?

I kept the builders separate and thought that might be a good next-PR where you could introduce the buildRustPlugin/buildGoPlugin hooks.

One problem I see with the current build is that the move to the pkgsCross (tried to mirror how treesitter did it) is that the default rust builder can't build the `wasm32-wasip1` target unless you specify `pkgsCross.wasi32.navidromePlugins.lyrics-plugin`. Maybe I need a different build block for if the target arch isn't wasi like treesitter did.

--edit--

Maybe I misunderstood your pkgsCross comment earlier. I'd used the `pkgsCross.wasi32.callPackage` after reading the [rust section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#compiling-wasm32-wasip1-package-compiling-wasm32-wasip1-package) of the docs.

--edit2--

there's a trailing commit b91ce1c that takes a swing at introducing hooks. The naming is a bit bulky but I'm working towards marrying the two plugin builders into a single function that can take the `constructDrv` and build hook and then let everything else "just work".
