From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 08:19:05 +0000
Message-ID: <440963.c3269471974@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3269471974
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then an easier way of doing this would be to change the module so that instead of causing a rebuild, the jemalloc is simply loaded into the environment by the  systemd unit.

seems like a good solution! use of the binary without the module is likely very rare, and those who do that can just add jemalloc themselves.

if one *wanted* to be pedantic, this would technically be a breaking change *if we assume that someone actually relies on jemalloc's debug options/logging/stats/etc*. however, since those are for debugging, they can probably be considered inherently unstable

what would we do with `enableJemalloc` in the package then? make it a no-op and add a warning if it deviates from the default?
