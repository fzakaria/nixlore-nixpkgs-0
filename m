From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 10:40:44 +0000
Message-ID: <591713.c7409046552@nixpkgs.nixlore.dev>
In-Reply-To: <591713@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#issuecomment-7409046552
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @moeleak If you look at the logs from the gha review that @iedame posted, I'm sure you should be able to figure out most issues with it. Once it actually all builds, then you can start testing whether it works (and most of the time, as long as it builds it generally also works)

@Mistyttm Thanks for the nudge. I've rebased this onto OBS 33.0.3 and fixed these issues that nixpkgs-review hit:

- aarch64-darwin: obs-studio now builds (clang's module cache needed a writable HOME, and OBS 33's C++20 sources need `CMAKE_CXX_SCAN_FOR_MODULES=OFF` under Ninja), and the plugins no longer inherit obs-studio's platforms, so on darwin only obs-studio rebuilds.
- The four Linux failures (obs-advanced-masks, obs-dvd-screensaver, obs-stroke-glow-shadow, distroav) were already failing on master and have been fixed there since (distroav by #592313).

nixpkgs-review now passes on x86_64-linux, aarch64-linux and aarch64-darwin. I also tested the basic functionality on my own mac including recording, streaming and some built-in plugins, which are working.
