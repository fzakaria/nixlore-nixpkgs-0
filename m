From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hdf5_2: make default version
Date: Sat, 07 Nov 2026 20:59:38 +0000
Message-ID: <584219.c6712946147@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219#issuecomment-6712946147
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I opened these 3 PRs that can be merged straight to `master`:

- https://github.com/NixOS/nixpkgs/pull/584681
- https://github.com/NixOS/nixpkgs/pull/584677
- https://github.com/NixOS/nixpkgs/pull/584675
- https://github.com/NixOS/nixpkgs/pull/584688

And TBH I'm not a big fan of enabling `szip` via `libaec` unconditionally. I do endorse the transition to `libaec` in `hdf4` & `gnudatalanguage`, but I think it'd be nice to keep this Nix argument for those of us that want to disable this & maybe other features for minimal builds that are deployed on small / embedded systems etc.

With the above PRs we can keep this PR with only a single commit `hdf5: make it point to hdf5_2`. A `strictDeps & __structuredAttrs` commit for `hdf5_1_14` can be done later in `staging` too.
