From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sat, 20 Dec 2025 10:05:30 +0000
Message-ID: <472619.c3677685537@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3677685537
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

documentation fix/discussion is over here: https://github.com/NixOS/nixpkgs/pull/472622

input into any of it would be valuable especially w.r.t. what properties we're trying to preserve by matching the various node inputs with eachother.

my understanding as for why splicing is broken: `override` and `overrideAttrs` effectively collapse any data relevant to splicing. i.e. `pnpm_10.override args` is _literally_ equivalent to `pnpm_10.__spliced.hostTarget.override args`.

then, the mere act of calling `pnpm_10.override { }` yields a "hostTarget"-type derivation that has no `__spliced` member. no matter if you add it to `nativeBuildInputs` or `buildInputs`, you get a `pnpm_10` intended to run on the host platform.

in our case, `pnpm_10` only ever goes into `nativeBuildInputs`, so the `override` isn't problematic if we're explicit about sourcing everything for the right platform: `pnpm = buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs_22; }`. if you're happy with that i could update the PR accordingly.

----
as an aside: it would seem to be possible to `override` in a way that's transparent to splicing:
```nix
pnpm =
let 
  __spliced = lib.mapAttrs 
    (offset: p: p.override { nodejs = nodejs.__spliced.${offset}; })
    pnpm_10.__spliced
  ;
in
  __spliced.hostTarget // { inherit __spliced; };
```

i'm not sure if the `__splicedPackages` machinery doesn't patch `override` like that simply because the two things were created as orthogonal features unaware of eachother, or if it's because applying that idiom to the entire package set would reveal too many edge cases where it fails.
