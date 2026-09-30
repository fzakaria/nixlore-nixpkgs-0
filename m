From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Wed, 30 Sep 2026 14:19:16 +0000
Message-ID: <565687.c5913152230@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5913152230
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame 

> I mean, I do question its usefulness because it has never built correctly and no one has complained so far.

I dunno; some codebases do use BSD Make, though, especially BSD codebases, and someone might desire to use such tools.

Anyway, as I said, I think the discussion should be whether to keep `*BSD` package sets compatible with Linux (`meta.platforms` or `meta.badPlatforms`), not whether to keep this particular package.

Perhaps I could create an issue for the discussion on `*BSD` packages, and after some time we would decide what to do with them?

> There is a PR from 2019 fixing the darwin build, but I assume that was for x86_64-darwin: #59278

I didn't notice that, but it was solving a completely different issue.

I am solving an issue with a `strsep` macro that just expands to a call to `sstrsep` (or how was that function called), but that function does not exist for us; on the other hand, we do have a `strsep` function, and it could use that one therefore. It defines the macro only when `HAVE_STRSEP` is not defined, which I am defining through flags.

```
appendToVar NIX_CFLAGS_COMPILE "-DHAVE_STRSEP"
```

> I'm not familiar with the *BSD ecosystems, so as long as it's building correctly or the platforms are properly restricted, I'd say it's reasonable. Is anyone more familiar with these packages who could give some input?

I am not much familiar with the *BSD ecosystems either; I also think every package should either build or have restricted platforms.

@alyssais is written as the only maintainer, but she said she wasn't really maintaining it.

I would consider the whole `netbsd` package set unmaintained therefore.

- https://github.com/NixOS/nixpkgs/issues/456489#issuecomment-3458595537

> We have hundreds of packages that have been failing continuously for years on darwin, which is more expensive to build:
> 
> * [treewide: mark as broken on darwin (last successful Hydra build 2025) #566570](https://github.com/NixOS/nixpkgs/pull/566570)
> * [treewide: mark as broken on darwin (last successful Hydra build 2025) #566517](https://github.com/NixOS/nixpkgs/pull/566517)
> * [treewide: mark as broken on darwin (last successful Hydra build 2025) #563737](https://github.com/NixOS/nixpkgs/pull/563737)
> * [treewide: mark as broken on darwin (last successful Hydra build 2024) #563346](https://github.com/NixOS/nixpkgs/pull/563346)
> * [treewide: mark as broken on darwin (last successful Hydra build in 2024) #458861](https://github.com/NixOS/nixpkgs/pull/458861)
> * [treewide: mark as broken on darwin (last successful Hydra build 2023) #563314](https://github.com/NixOS/nixpkgs/pull/563314)
> * [treewide: mark as broken on darwin (last successful Hydra build in 2023) #458798](https://github.com/NixOS/nixpkgs/pull/458798)
> * [pycoin: mark as broken on darwin (last successful Hydra build 2021) #563295](https://github.com/NixOS/nixpkgs/pull/563295)

I don't think this package is mentioned in either of these issues? 😅

> So all things considered, if there is a use case for this, why not?

I think the whole `netbsd` package set might be really useful when using Nix on a BSD system. Also, like I said, if we are to mark these packages as incompatible with Linux and Darwin, I think we should have a discussion on this topic in a dedicated issue, a thread, or something similar.
