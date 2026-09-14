From: "alpblkba" <alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: mark Darwin unsupported
Date: Mon, 14 Sep 2026 19:45:24 +0000
Message-ID: <562403.c5669815588@nixpkgs.nixlore.dev>
In-Reply-To: <562403@nixpkgs.nixlore.dev>
References: <562403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562403#issuecomment-5669815588
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is is "doesn't build" unsupported, or "cannot run" unsupported?

@NickCao in this case "doesn't build" since the intent of this PR is not to make wl-clipboard work on macOS. it is only a metadata fix.
Currently, wl-clipboard is marked with platforms = lib.platforms.unix, which includes Darwin, so Nixpkgs initially treats it as supported there. But wl-clipboard depends on Wayland, and Wayland is already marked unsupported on Darwin. as a result, evaluation/build fails later through that dependency. this PR adds Darwin to badPlatforms so wl-clipboard is rejected directly at the package metadata level instead of appearing supported and then failing through Wayland. the motivation is the current build/evaluation behavior in nixpkgs, not merely that the program cannot run on macOS.
