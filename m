From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Mon, 05 Jan 2026 22:48:16 +0000
Message-ID: <437306.c3712350475@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3712350475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know that at least @SuperSandro2000 and @GaetanLepage are aware that different versions of the same package cannot be used within `python3Packages`. Please explain why this was approved anyway.

I'm aware that we should avoid it in general, but in this case it did improve the overall situation as the consumers were mostly leaf packages.
IIRC, introducing both versions simultaneously allowed to fix several packages without bringing additional regressions.

There are currently several libraries simultaneously packaged at different versions or sources: `numpy_1`/`numpy_2`, `cython_0`/`cython`, `pydantic_1`/`pydantic`, `pygame-ce`/`pygame`...

My understanding is that this should be avoided, except when it makes more good than harm.
I've not revisited the `lsprotocol` since then, and I'd be glad to drop 2023 if it doesn't break too many packages, but if we're just introducing regressions for the sake of following a general policy, then I'm not sure to be on board.
