From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Wed, 03 Sep 2025 16:47:16 +0000
Message-ID: <435249.c3250002381@nixpkgs.nixlore.dev>
In-Reply-To: <435249@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#issuecomment-3250002381
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> [...]
> ### `x86_64-darwin` (sandbox = true)
> ❌ 2 packages failed to build:

Regarding this, I was able to get the tests to build when limiting the test workers arbitrarily with `-j4`. @backwardspy was kind enough to also try this PR on native x86_64-darwin hardware, and without the worker limit, we also hit timeouts there, so it doesn't seem to be just a Rosetta limitation.

I am not sure if we should do an `lib.optionalString (isDarwin && isx86_64) "-j4"` or similar, or just disable doCheck for x86.
