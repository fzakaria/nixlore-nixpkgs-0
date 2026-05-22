From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Fri, 22 May 2026 09:39:38 +0000
Message-ID: <522703.c4517524138@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4517524138
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am aware there is only one version, but if the data has change in the past it may change in the future. 

If the database dump changes after a new pnpm version, it should be caught by `nixpkgs-review` (which we run for every pnpm update on x86_64-linux, sometimes all packages, sometimes only a few packages break). Then if we can, we'd modify the `pnpm-fixup-db-state` to produce the older version's hash if possible, otherwise introduce a new pnpm version (like with `pnpm_10_29_2`  where pnpm broke electron-builder's build script and electron builder STILL hasn't made their fix released in 26.8.2 into their "latest" tag) with pnpm version specefic `fetchPnpmDeps` changes, or add new `fetcherVersion` specific changes if we spot issues after the version was merged (or if the changes are unrelated to the pnpm version and/or can be "backported" for older pnpm versions).

I'm not sure how could we improve this workflow or prepare better for upcoming breaking changes (which IMO should be only for major pnpm versions but we even get those for patch releases like #522531).

Sorry for my rants, but I'm somewhat fed up with upstream. This SQLite change is our fault, we should'we tested it on all platforms and shouldnt've assumed that database files are reproducible.
