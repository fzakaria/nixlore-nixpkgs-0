From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Thu, 23 Apr 2026 16:12:39 +0000
Message-ID: <512735.c4305998598@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4305998598
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the upstream issue:
> 
> > I've temporarily disabled the block for the `python-requests` UAs again.
> > I would also recommend that you download the files directly from the CDN instead of going through our API servers: e.g. https://static.crates.io/crates/libc/0.2.185/download or https://static.crates.io/crates/libc/libc-0.2.185.crate. That addresses the rate limit concern mentioned in [NixOS/nixpkgs#512735 (comment)](https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4303950129) since the 1 req/sec limit only applies to our API servers.
> > for completeness, the technically correct path for downloading crates is: load https://index.crates.io/config.json, look at the `dl` key in the JSON file, build the download URL via `{dl}/{name}/{version}/download`.
> 
> Since it sounds like the rate limit isn't an immediate problem for us, I suggest we do the file-copying hack now on unstable and 25.11 to get a UA set so the crates.io admins can reinstate the block, and if it would be feasible when cleaning up on `staging`, adjust the fetcher to follow the `config.json` protocol and possibly split up FOD-relevant parts of the fetcher cleanly. That should avoid hitting their API server at all and I wouldn't be surprised if it means faster downloads.
> 
> (`importCargoLock` will presumably need similar adjustment if it doesn't do this already? But is rarely used within Nixpkgs therefore less urgent.)

Btw I have a WIP PR refactoring the entire fetcher that (among other things) addresses the `.dl` key usage: https://github.com/NixOS/nixpkgs/pull/399775
(using the `static.` url speeds up the fetcher by a lot)

It also sets a user agent key, because some non-crates-io registries I tested didn't work without it. See https://doc.rust-lang.org/cargo/reference/registry-web-api.html#web-api for the expected user agent string.

I don't think we should land my PR since it is pretty big, just wanted to share it here.
