From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: allow spaces in pathsToLink
Date: Thu, 04 Dec 2025 09:12:49 +0000
Message-ID: <451871.c3611020526@nixpkgs.nixlore.dev>
In-Reply-To: <451871@nixpkgs.nixlore.dev>
References: <451871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451871#issuecomment-3611020526
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks python environments for me on darwin, according to my bisection
>
> ```
> ❯ nix shell --impure --expr 'with import ./. {}; python3.withPackages (p: [ p.requests ])' --command python3 -c "import requests"
> Traceback (most recent call last):
>   File "<string>", line 1, in <module>
>     import requests
> ModuleNotFoundError: No module named 'requests'
> ```
>
> ```
> git bisect start
> # status: waiting for both good and bad commits
> # good: [2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15] wezterm: 0-unstable-2025-10-05 -> 0-unstable-2025-10-14 (#453067)
> git bisect good 2fb006b87f04c4d3bdf08cfdbc7fab9c13d94a15
> # status: waiting for bad commit, 1 good commit known
> # bad: [117cc7f94e8072499b0a7aa4c52084fa4e11cc9b] python3Packages.youtubeaio: 2.1.0 -> 2.1.1 (#463577)
> git bisect bad 117cc7f94e8072499b0a7aa4c52084fa4e11cc9b
> # bad: [0d7a62e369ba2103de0451574ed73f6cff0127cb] wxGTK3{1,2,3}: fix darwin build failure; audacity: fix darwin build failure (#459646)
> git bisect bad 0d7a62e369ba2103de0451574ed73f6cff0127cb
> # good: [a958b154f34391206f1d0cc7323b6af93aa48693] skrooge: 25.4.0 -> 25.10.0 (#453379)
> git bisect good a958b154f34391206f1d0cc7323b6af93aa48693
> # good: [657ea48755fcd43f58bb22e7cee78c514d5d96b5] gswatcher: 1.7.2 -> 1.7.3 (#459287)
> git bisect good 657ea48755fcd43f58bb22e7cee78c514d5d96b5
> # skip: [b4da6b04a59b2a929cef5d5e00c4eaeb9e021d73] libdrm: 2.4.126 -> 2.4.127 (#452867)
> git bisect skip b4da6b04a59b2a929cef5d5e00c4eaeb9e021d73
> # bad: [de70a1a6bcde66bc81c4e8eca2d3a16682649928] libadwaita: 1.7.8 → 1.8.rc
> git bisect bad de70a1a6bcde66bc81c4e8eca2d3a16682649928
> # skip: [5cb3e472422065997bfe434628763005dbc79e2f] Merge remote-tracking branch 'origin/staging-next' into staging
> git bisect skip 5cb3e472422065997bfe434628763005dbc79e2f
> # good: [d37154c920e397639525853c7b288750abe1fd53] apple-sdk_{11,12,13}: add to aliases.nix
> git bisect good d37154c920e397639525853c7b288750abe1fd53
> # bad: [1e0016690fa8fdb5af1bb80434df0824323fbc42] kexec-tools: 2.0.31 -> 2.0.32
> git bisect bad 1e0016690fa8fdb5af1bb80434df0824323fbc42
> # good: [33735c24b9c61ed20be578b87c7d0fc3fc834d2a] Merge branch 'haskell-updates' into staging
> git bisect good 33735c24b9c61ed20be578b87c7d0fc3fc834d2a
> # bad: [6c808af18297c1cce3ddcc0e4afbe8dc1be60871] Merge staging-next into staging
> git bisect bad 6c808af18297c1cce3ddcc0e4afbe8dc1be60871
> # good: [07f5fa1e85a4fd200104cabc1fb4ecd8b943c33b] v4l-utils: 1.30.1 -> 1.32.0 (#449220)
> git bisect good 07f5fa1e85a4fd200104cabc1fb4ecd8b943c33b
> # good: [64c3d763875d8ecb95f152eb670f18db18e6c82b] dash: 0.5.12 -> 0.5.13.1 (#446025)
> git bisect good 64c3d763875d8ecb95f152eb670f18db18e6c82b
> # bad: [075b427cc548cf66d86fda4a7444e24de32226d3] uv: 0.9.3 -> 0.9.4 (#453412)
> git bisect bad 075b427cc548cf66d86fda4a7444e24de32226d3
> # good: [2463a63ca5d6644df476c56f0f92cfabb133fab0] Merge staging-next into staging
> git bisect good 2463a63ca5d6644df476c56f0f92cfabb133fab0
> # good: [0f767d378ecaa3f707de5b89d5ef4ca69c1a466c] Merge staging-next into staging
> git bisect good 0f767d378ecaa3f707de5b89d5ef4ca69c1a466c
> # bad: [addd85b5d06ea90d5a7923956a65baf96bcd1e9f] buildEnv: allow spaces in pathsToLink (#451871)
> git bisect bad addd85b5d06ea90d5a7923956a65baf96bcd1e9f
> # bad: [fbe214434a678004f8631a8f893d5c089e534db9] buildEnv: change pathsToLink to json decoding
> git bisect bad fbe214434a678004f8631a8f893d5c089e534db9
> # first bad commit: [fbe214434a678004f8631a8f893d5c089e534db9] buildEnv: change pathsToLink to json decoding
> ```
interesting, i will try and reproduce on my own side
