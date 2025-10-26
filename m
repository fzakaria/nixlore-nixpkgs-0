From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: drop outdated flags from setupHook
Date: Sun, 26 Oct 2025 05:35:58 +0000
Message-ID: <455592.c3448033481@nixpkgs.nixlore.dev>
In-Reply-To: <455592@nixpkgs.nixlore.dev>
References: <455592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455592#issuecomment-3448033481
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would mean that Qt would stay broken until next staging merge right?

Yeah. If it's critical that Qt be fixed before that we could add `-DCMAKE_FIND_FRAMEWORK=FIRST` to `qtbase`'s `cmakeFlags` on Darwin, which works around the issue. That's still a fair amount of rebuilds, though (qt and all dependents), so even a PR of that size might want to go to staging (I am unsure of the exact threshold), and if that's the case then we'd be waiting for staging anyway.

(I'm reading that paragraph and it sounds dismissive, which is not how I meant it! My point is just that I don't have the knowledge or authority to decide whether a PR doing the smaller-scale fix would be accepted, but such a PR is definitely possible).
