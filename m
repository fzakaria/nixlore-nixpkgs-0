From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: assert fetcherVersion to only allow supported values
Date: Sun, 27 Jul 2025 12:05:47 +0000
Message-ID: <427828.r3059488259@nixpkgs.nixlore.dev>
In-Reply-To: <427828@nixpkgs.nixlore.dev>
References: <427828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427828#pullrequestreview-3059488259
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For protecting users from doing something stupid like `fetcherVersion = 10000` then wondering why they got a new hash, I like this change.

I'm not a huge fan of deprecating older `fetcherVersion`s in the future, for now it doesn't seem to be a big maintenance burden on us, and it would annoy users. For that I think we should use `warn` instead of `throw` for some release cycles.

What about potential hash changes by PNPM? For example when upgrading from `pnpm_10` to a future `pnpm_11`, the hash would probably change only by the major version bump. In this case, we should already include the previous fetcher changes by default. For example a package using `pnpm_11.fetchDeps` should already have the consistent permissions fix (unless it was fixed in PNPM itself). I think this should be done by only allowing  `fetcherVersion >= 2` for `pnpm_11`, but this can be done in that PR, not necessarily here.
