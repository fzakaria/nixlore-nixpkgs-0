From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] automake: 1.18.1 -> 1.19
Date: Thu, 10 Sep 2026 19:20:16 +0000
Message-ID: <561937.c5624168646@nixpkgs.nixlore.dev>
In-Reply-To: <561937@nixpkgs.nixlore.dev>
References: <561937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561937#issuecomment-5624168646
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think something like this should work:
> 
> ```nix
> # On automake116x
> {
>   automake119x,
>   ...
> }:
> stdenv.mkDerivation (finalAttrs: {
>   inherit (automake119x) setupHook;
> })
> ```

oh it does, thanks! so sure, why not. it's mostly just file renames, so let's make it happy.

while doing so, i decided to be even more aggressive and declare that we just have `automake` now. at some point we had like,,,, five versions of automake, but i think that's mostly unnecessary. we have very few users of `automake116x` right now (exactly 1), and i think it Makes Sense to have one just be the default. if folks disagree and would rather us go back to having `automake119x` as the "main" name with `automake = automake119x;` in all-packages.nix, then we can do that too, but personally i like this structure more.
