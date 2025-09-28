From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Sun, 28 Sep 2025 10:54:42 +0000
Message-ID: <445213.c3342912900@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3342912900
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today is the last day of my rotation, tomorrow @maralorn will take over.

We've been able to merge the [update to 9.10](https://github.com/NixOS/nixpkgs/pull/429810) into staging-next in the last two weeks. This hasn't reached master yet and we should keep an eye on `staging-next` and look into extra regressions. Notable remaining regressions I know of:

- [ ] Stackage LTS updated the `gi-g*k*` packages to their Gtk 4 compatible versions. Some notable packages don't support this and haven't switched to the name spaced `gi-g*k3` packages yet. As a result e.g. `taffybar` (https://github.com/taffybar/taffybar/issues/606, https://github.com/NixOS/nixpkgs/issues/446879) and `termonad` (https://github.com/cdepillabout/termonad/issues/250, https://github.com/cdepillabout/termonad/issues/253, https://github.com/NixOS/nixpkgs/issues/446880) will be broken when `staging-next` is merged into `master`.
- [x] A fix for `spago` is waiting for review at https://github.com/NixOS/nixpkgs/pull/324944

This PR is currently blocked on an issue introduced by #443159 which assumes ~~that every Haskell package includes a cabal file at `${pname}.cabal`. This is not the case for e.g. `pkgs.naproche` and probably also violated downstream sometimes. See also [above](https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3340455459).~~ Edit: Note that in the case of `naproche` this wasn't actually the problem. Here, the issue was that the cabal file only gets created in `prePatch` by `hpack` and we were attempting to `sed` before that.

I want to fix this issue before/as @maralorn takes over and would like feedback on the approach to take. In principle, I think there are two possiblities:

1. In `postUnpack`, we search for `*.cabal` and store that for use in the generic builder. This should work, as Cabal requires that there is only a single `.cabal` file per directory.
2. We only run the `sed` removing CRLF when we are pulling in a Hackage revision. In this situation, we already assume that `${pname}.cabal` exists (which is somewhat reasonable). This is the main situation when we need the `sed` as well. However, it could hide issues with the `sed` since it would never run for unrevised package versions.

Edit: I've committed a fix for this issue now (which I was able to build `pkgs.naproche` locally with).
