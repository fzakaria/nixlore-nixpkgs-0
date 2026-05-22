From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaec: 1.1.6 -> 1.1.7
Date: Fri, 22 May 2026 19:32:16 +0000
Message-ID: <522876.r4348397576@nixpkgs.nixlore.dev>
In-Reply-To: <522876@nixpkgs.nixlore.dev>
References: <522876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522876#pullrequestreview-4348397576
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(Development seems to have moved to GitHub. Will open a PR to migrate source in a bit.)

Changelog: https://github.com/Deutsches-Klimarechenzentrum/libaec/blob/v1.1.7/CHANGELOG.md
Diff: https://github.com/Deutsches-Klimarechenzentrum/libaec/compare/v1.1.6...v1.1.7

Fixes some possible overflows and add some extra defensive checks, so I'll mark for backport. Seems very low-risk.

Built `libaec` and all direct referrers (from `rg libaec`) on x86_64-linux and things went fine:
- `libaec`
- `eccodes`
- `gnudatalanguage`
- `rPackages.Rhdf5lib`
- `(import ./. {}).netcdf.override { szipSupport = true; }`
- `(import ./. {}).hdf5.override { szipSupport = true; }`

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
