From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flood: fails to build on linux with pnpm-deps hash mismatch
Date: Mon, 21 Jul 2025 10:59:30 +0000
Message-ID: <427044.c3096210475@nixpkgs.nixlore.dev>
In-Reply-To: <427044@nixpkgs.nixlore.dev>
References: <427044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427044#issuecomment-3096210475
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash is also wrong in `aarch64-darwin`:

```
error: hash mismatch in fixed-output derivation '/nix/store/mgmn6j3764za5dg991jmdvrh2w3f1lfs-flood-pnpm-deps.drv':
         specified: sha256-i1szy2JVKvq2rcL0l51vmsLano4l88s97EQPN9g4Qq4=
            got:    sha256-xoCRZUJkdR4X5hszM5gaOyWXLNCbzG5CzF+6OXGEy1k=
error: 1 dependencies of derivation '/nix/store/zgxr8wbg99x3kk3qddlifqzy97hni9xr-flood-4.9.5.drv' failed to build
```

Very likely the hash changed when `dontNpmPrune = true` was added.
