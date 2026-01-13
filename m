From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Tue, 13 Jan 2026 22:34:35 +0000
Message-ID: <479442.c3746873864@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3746873864
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, personally I think this *should* be written in Rust. Rust seems to be the preferred language among the systemd team, and that's who's ultimately going to be maintaining this long term. It's also good to minimize the number of languages that team has to be good at. And it would help with the future potential of sharing more code among the various in-house Rust programs in NixOS these days.

The things mentioned with tooling and bootstrapping I think aren't an issue. Whether it's the go compiler or the Rust toolchain and a few Rust dependencies, these things are only needed when the program is built. The resulting program will be cached by Hydra, so users will not be compiling it themselves either way. As for bootstrapping, NixOS already requires Rust in the bootstrap path between `switch-to-configuration-ng`, `make-initrd-ng` (used in the `shutdownRamfs`), and I think spidermonkey is in there somewhere.

That said, I don't think we should block this PR on requiring you to rewrite it in rust. I would prefer that we have this in Go than in Bash. But given that I'd prefer Rust even more, I think I will try my hand at doing this in Rust myself, if you'll give me the evening to try that.
