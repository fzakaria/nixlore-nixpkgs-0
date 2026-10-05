From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librelane: allow ciel 3.x; pdk-ciel: 2.6.1 -> 3.0.0
Date: Mon, 05 Oct 2026 09:06:54 +0000
Message-ID: <566725.c5991422160@nixpkgs.nixlore.dev>
In-Reply-To: <566725@nixpkgs.nixlore.dev>
References: <566725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566725#issuecomment-5991422160
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for checking! The `librelane` failure here is unrelated to this PR's `ciel`/`pdk-ciel` changes — it's a pre-existing breakage on master: `librelane` depends on `openroad`, and `openroad`'s `dbSta` test suite segfaults inside Boost.JSON's array allocator when built with the current default `gcc16` + `boost` 1.91 (a GCC 16 miscompilation of Boost.JSON 1.91's internal array code). That's also why it passes on aarch64-darwin: `openroad` skips its test suite there.
> 
> Fix is up in #570254 (add Boost 1.92.0) and #570255 (bump default boost to 1.92, targeting `staging` since it's a mass rebuild). Once those land, this PR's `librelane` build should pass too.
> 
> 🤖 Generated with [Claude Code](https://claude.com/claude-code)
> 
> https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

Thanks for the context.

Yet, once more, I *strongly* encourage you to stop using LLMs for direct human-human communication. Please take the time to phrase such statements in your own words. This is for everyone's benefits.

(and although I would never get this far personally, people might get you banned at some point).
