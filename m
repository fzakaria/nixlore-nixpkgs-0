From: "schrobingus" <schrobingus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: support darwin, add schrobingus as maintainer
Date: Mon, 10 Aug 2026 23:24:34 +0000
Message-ID: <551264.c5247155450@nixpkgs.nixlore.dev>
In-Reply-To: <551264@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264#issuecomment-5247155450
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should probably symlink those relevant assets, since the extracting definitely is a bit redundant. Will apply the suggested Bashisms as well, since they're a bit cleaner than what I did. I did have DeepSeek assist me with the first sed instruction to separate `MACOS_BUNDLE` and `MACOS_USE_DEPENDENCIES`, since I'm not that well versed with it, but everything else (including the latter instructions) is my own.

I'll add myself as a maintainer in the next commit, since I might contribute to OpenRCT as CMakeLists was quite stubborn on Mac overall (would consistently try to keep downloading the present assets due to implicit overrides) and could use some changes. :^)

EDIT: I realized symlinking is kind of unnecessary, when the data directory is mostly ignored in Darwin. I'll just point the initial extraction to either the data directory or the build directory, based on whether or not the target is Darwin.
