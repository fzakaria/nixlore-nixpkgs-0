From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix changed hashes due to sqlite bump by reverting to old format
Date: Mon, 06 Jul 2026 16:29:50 +0000
Message-ID: <538919.c4895194365@nixpkgs.nixlore.dev>
In-Reply-To: <538919@nixpkgs.nixlore.dev>
References: <538919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538919#issuecomment-4895194365
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this does not fix `tests.pnpm.pnpm_11_v3`
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/0siv3rzbhx27p1kr3x3cv5zvsqwhp5l4-pnpm-test-salted-lp6nzp1pd5x3-pnpm-deps.drv':
>            likely URL: (unknown)
>             specified: sha256-+Vrv5ZiVIARDZrR5/4OYRmaecQQZmcZFtMjK4qhXKb8=
>                   got: sha256-5WDyTRQMI9yww0Ts4pb6y5dn9fHyO2brGPoi3NAJ23w=
>         expected path: /nix/store/vdxbncgd1149r1ya859rk5pnxifjg3nk-pnpm-test-salted-lp6nzp1pd5x3-pnpm-deps
>              got path: /nix/store/vam1rfkvhd8cl53axyb96b80vwk8f15g-pnpm-test-salted-lp6nzp1pd5x3-pnpm-deps
> error: 1 dependencies of derivation '/nix/store/yc1v068m5pgg30mgl3apan0x8y7p4j83-pnpm-test-11.9.0.drv' failed to build
> ```

That test is for `fetcherVersion = 3` that has the raw SQLite database in the FOD. With the current, latest `fetcherVersion = 4` we store only the dump of the DB.

Probably we should migrate all pnpm 11 packages using version 3 to 4 and drop version 3.
If that sounds good I'd appreciate if someone could migrate all instances in nixpkgs and target staging-next (including this PR's fix for `fetcherVersion = 4` or another solution), I'm short on time again.
