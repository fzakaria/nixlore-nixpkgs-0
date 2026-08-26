From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.platforms: preprocess instead of generating at eval time
Date: Wed, 26 Aug 2026 20:28:24 +0000
Message-ID: <550871.r5034789058@nixpkgs.nixlore.dev>
In-Reply-To: <550871@nixpkgs.nixlore.dev>
References: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871#pullrequestreview-5034789058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is less pretty but if the data says this is faster on the hot path of eval, that's more important.

The only little "important" thing I'm missing is an explicit statement that it's done this way for perf reasons such that nobody thinks about tearing down chesterton's fence in the future.

The code looks good to me at a glance. I'm a bit unsure about dropping the test fixtures because I don't think it'd catch a broken generation logic anymore? Pretty sure the test would still pass if `generate = _: [ ]`.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
