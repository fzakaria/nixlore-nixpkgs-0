From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:35:59 +0000
Message-ID: <530947.rc3404819515@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3404756062@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3404756062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404819515
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/pinned.json b/ci/pinned.json
> @@ -9,22 +9,9 @@
>        },
>        "branch": "nixpkgs-unstable",
>        "submodules": false,
> -      "revision": "cbb5cf358f50aa6acc9efd6113b7bcfbc352cd73",
> -      "url": "https://github.com/NixOS/nixpkgs/archive/cbb5cf358f50aa6acc9efd6113b7bcfbc352cd73.tar.gz",
> -      "hash": "sha256-IX7G1dlKrOqPOImfbo7ADDfV5yU1+j+MRChI3TL4tAA="
> -    },
> -    "treefmt-nix": {

```
Error: Multiple commits touch ci/pinned.json in this PR:
524e78abe63b72872ca0053e9d658961fd868a82
e23e6c5ab92fbc3449d937d0d33df0b098cf8afd
```

Our CI lints changes to `pinned.json`, in particular it does a more extensive eval comparison to identify performance regressions on new `nix` versions.

We need all changes to this file to be in a single-commit per-PR.

EDIT: ah, this is probably just cause we were based on #530903
