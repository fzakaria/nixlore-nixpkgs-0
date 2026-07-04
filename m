From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sat, 04 Jul 2026 13:33:33 +0000
Message-ID: <538311.r4629671144@nixpkgs.nixlore.dev>
In-Reply-To: <538311@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#pullrequestreview-4629671144
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I’d like this hack to go away, but I think it’ll take a bit of additional work to make that happen.

We do still nominally support upgrading systems from Nix 2.18, which does not have the fix, and we’re unlikely to ever bump the version requirement given that Lix forked from 2.18 and has frozen the language version – hence moving to a feature detection model in https://github.com/NixOS/nixpkgs/pull/433057. So if we wanted to enforce the fix – which was a breaking evaluation semantics change, albeit to more sensible semantics – we’d need to do some kind of feature detection in `minfeatures.nix`. In particular, Nix and Lix both did independent fixes that I believe differed in implementation details, and I don’t think anyone has validated that the two fixes actually agree on the tricky cases (especially since it’s hard to determine what the semantics should be in the first place when using chroot stores).

It was very painful to debug the issues caused by the chroot store bug – see https://github.com/NixOS/nixpkgs/pull/369694 for more detail about that – and `lib.fileset` is mostly useful for third‐party packages used for development rather than within Nixpkgs (because there’s little reason to filter source trees in Nixpkgs to avoid rebuilds; a `src` directory usually works just as well).

So I would like us to be careful about having appropriate safeguards before reverting this: say, ensuring that we run the `lib.fileset` tests inside a chroot store as part of our `lib` test builds, that those successfully detect the issue we kept running into previously. and that any divergences between Nix and Lix would be caught by the existing CI stuff that does outpath comparison between them on upgrades.

That said – a silver lining is that NixOS upgrades *likely* aren’t using chroot stores, so although those are important for the installer we might be able to get away with them not quite working right across upgrades. We could perhaps do a very simple `lib.fileset` call in `minfeatures.nix` to detect wrong result in unfixed versions when using chroot stores – that wouldn’t impact anyone upgrading from versions without the fix as long as they’re not using a chroot store, and would ensure that things fail early in the installer tests if it ever regressed again rather than causing really opaque failures. I would feel more confident with thorough `lib` test coverage for the chroot store case, but I could live with just a `minfeatures.nix` check if it’s feasible.

Less critical: it would be nice if this targeted `staging-next`, as it will otherwise cause conflicts in `pkgs/top-level/default.nix` due to the `x86_64-darwin` drop, and it would be nice to have more explanation in the commit message and the standard revert footer for the commit it’s undoing.
