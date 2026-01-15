From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 08:44:39 +0000
Message-ID: <480141.rc2693471019@nixpkgs.nixlore.dev>
In-Reply-To: <480141.rc2692229954@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.rc2692229954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2693471019
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/pinned.json b/ci/pinned.json
> @@ -9,9 +9,9 @@
>        },
>        "branch": "nixpkgs-unstable",
>        "submodules": false,
> -      "revision": "ee09932cedcef15aaf476f9343d1dea2cb77e261",
> -      "url": "https://github.com/NixOS/nixpkgs/archive/ee09932cedcef15aaf476f9343d1dea2cb77e261.tar.gz",
> -      "hash": "1xz5pa6la2fyj5b1cfigmg3nmml11fyf9ah0rnr4zfgmnwimn2gn"
> +      "revision": "61db79b0c6b838d9894923920b612048e1201926",

Thanks for your insight!

> Aka confirm both CI jobs in separate pushes.

I wonder how practical it'd be for eval and the ratchet job to do commit-by-commit comparisons, when the diff contains `ci/pinned`?

It seems super awkward that (in practice) the hash consistency and performance ratchet checks are fighting against treefmt, when updating `ci/pinned` with new formatter versions.


> It could be that some outpath change is triggered by a new nixfmt changing a file that is included via something like `src = ./.`
or so,

Makes sense. There could also be genuine input files affected by formatting changes, such as markdown files with embedded nix codeblocks.
