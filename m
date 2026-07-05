From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Sun, 05 Jul 2026 22:46:15 +0000
Message-ID: <522703.c4887853926@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4887853926
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has now broken FOD hashes because of a SQLite update, as predicted.

Can you expand on this? I've tried rebuilding a random pnpm 11 package's (`your_spotify`'s) `pnpmDeps` attribute that is using `fetcherVersion = 4` and it passed, so it correctly gave the same hash.
With `fetcherVersion = 3` we stored the SQLite DB in the FOD that caused hash mismatches, that's why we're only storing a DB dump in `fetcherVersion = 4`.
