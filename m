From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc, cdimgtools, docutils and other packages using fetchFromRepoOrCz cannot download sources from the UK
Date: Fri, 10 Oct 2025 19:39:40 +0000
Message-ID: <444342.c3392068406@nixpkgs.nixlore.dev>
In-Reply-To: <444342@nixpkgs.nixlore.dev>
References: <444342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444342#issuecomment-3392068406
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The derivation for docutils in nixpkgs [...] has some comments about not being able to use fetchgit.
>
> > Note: this package is used to build LLVM’s documentation, which is part of the Darwin stdenv. It cannot use fetchgit because that would pull curl into the bootstrap, which is disallowed.

Do we get different hashes/how hard would it be to maintain `postPatch`es to ensure that `fetchFromRepoOrCz` hash matches `fetchsvn`/`fetchurl`? I'm not aware of any good infra for these situations, but if the hashes match, we could at least expose those additional variants of the FOD somewhere reachable via `recurseIntoAttrs`, and notify the user about the attribute names in a `failureHook`... these variants would not have had to care about bootstrap
