From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: facetimehd-calibration
Date: Thu, 28 Aug 2025 21:22:52 +0000
Message-ID: <430685.c3234981903@nixpkgs.nixlore.dev>
In-Reply-To: <430685@nixpkgs.nixlore.dev>
References: <430685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430685#issuecomment-3234981903
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From that PR:

> `--retry-all-errors` is the only way to make curl robust against this type of failure.

I still think that's the case, and I haven't seen the sort of error that @lolbinarycat describes since merging it (and I used to see it semi-often.)

The `--continue-at -` means that `curl` will use whatever it has already downloaded in a smart way as it retries, making use of the range header to do so. It's a smart and good option to have!

That addition of that flag is what caused this derivation to break, since it used the `-r` flag to pull a specific chunk of a larger file... and `--continue-at -` and `-r` are mutually incompatible.

Since this was the only derivation in nixpkgs that used the `-r` flag, and I couldn't find any others with a search throughout GitHub, I came to the conclusion that a more targeted fix of just `facetimehd-calibration` was what was called for.
