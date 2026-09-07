From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 13:33:20 +0000
Message-ID: <559623.c5571416101@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5571416101
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Yes, your log confirms it: the link command requests both `-arch x86_64` and `-arch arm64`, then ignores Qt, wxWidgets and other ARM64-only libraries while linking the x86_64 slice. It ends with `symbol(s) not found for architecture x86_64`.

The latest single commit, `92592461c85a`, sets `CMAKE_OSX_ARCHITECTURES` from `stdenv.hostPlatform.darwinArch` and [sets the deployment target](https://github.com/NixOS/nixpkgs/pull/559623/changes#diff-a588ee31893e1453e82e64ba2d408fd27a924447cf9c7d65f351b01374f5bfc5R133) from `stdenv.hostPlatform.darwinMinVersion`. I also submitted the reusable fixes upstream and switched to pinned `fetchpatch2` downloads: audacity/audacity#12021, musescore/muse_framework#278 and musescore/muse_deps#47.

Configuration smoke checks preserve arm64 only and the configured minimum across both setup modules. Native Darwin verification is now running in my own review fork: https://github.com/johnrichardrinehart/nixpkgs-review-gha/actions/runs/34127227822 . No successful Darwin build claimed yet.
