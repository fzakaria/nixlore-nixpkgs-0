From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: security patches of 2026-05-14
Date: Fri, 15 May 2026 06:49:42 +0000
Message-ID: <520239.c4457632965@nixpkgs.nixlore.dev>
In-Reply-To: <520239@nixpkgs.nixlore.dev>
References: <520239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520239#issuecomment-4457632965
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening the PR!

I fixed the commit message prefixes (`postgres_xx` -> `postgresql_xx`), added the link to the release notes to the commit messages as well.

> Postgres 14 has been announced to be EOL as well, we should drop this afterwards IMHO, but I'll leave this desicion to the maintainers.

No, it has not been announced "to be EOL [immediately]". It will be EOL in *November*, as usual. We have a policy for its removal, see https://github.com/NixOS/nixpkgs/blob/9885d46f5002d060d38adda8cc3d789847e12a2a/nixos/modules/services/databases/postgresql.md?plain=1#L234-L256.

> Uh yeah let's do staging for this one

No, we should not do staging. Some of these CVEs are quite severe. staging-next *might* be OK at this time, but we usually merge the postgresql updates straight into master. It's just that, over time, the number of rebuilds creeps up, again and again. It's probably time for another sweep across packages using `postgresql`, where they could/should be using `libpq` instead...

I rebased on master and plan to merge despite the CI failure blocking that merge.

That is, after I built this on different platforms and ran the test. On it...
