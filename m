From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: warp-terminal LICENSE
Date: Wed, 13 May 2026 16:47:31 +0000
Message-ID: <515098.c4443317496@nixpkgs.nixlore.dev>
In-Reply-To: <515098@nixpkgs.nixlore.dev>
References: <515098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515098#issuecomment-4443317496
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @caverav, I already have a branch for the open-source `warp-terminal` work here: https://github.com/FlameFlag/nixpkgs/commit/2513f207938e5805b828ba8443b6fcf7f51fd6c4

I’ve been busy, so I haven’t had time to fully test it yet

The main complication is the Darwin build. Warp’s Metal shaders need Apple’s proprietary Metal compiler toolchain (`metal`/`metallib`) from Xcode. Nixpkgs cannot use these tools as normal build inputs, so the shaders cannot be compiled inside nix

On my branch I work around this by including a precompiled `shaders.metallib`. It uses a small patch to copy that file into `OUT_DIR` instead of running `xcrun metal`/`xcrun metallib` during the build. I also included `scripts/build-metallib.py`, which can regenerate the file on macOS from the pinned Warp source revision

So the macOS build is _mostly_ from source, but it still contains a prebuilt Metal shader library. Because of that, I think we would need at least one or two other macOS users to run the included script and confirm that they get the same `shaders.metallib`. The maintenance issue is that this would need to be repeated whenever the shader source changes and the `metallib` has to be regenerated

Worst case, if this is not acceptable or turns out to be too cumbersome to maintain, Darwin may have to stay on the binary package for now
