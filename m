From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: Remove __allowFileset option
Date: Sun, 05 Jul 2026 07:53:28 +0000
Message-ID: <538311.c4885300314@nixpkgs.nixlore.dev>
In-Reply-To: <538311@nixpkgs.nixlore.dev>
References: <538311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538311#issuecomment-4885300314
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy 
As you clearly explained that version check is meaningless, I agree on the fact that a check to `minfeatures.nix` should be added to detect that `builtins.filterSource` works as expected, at very least that it does not behave as before fix for https://github.com/NixOS/nix/issues/11503 was merged.

The nix issue has its own regression test in nix: https://github.com/NixOS/nix/pull/12512/changes#diff-6da8d04dba077db70d2324f9dc907fb2c94e5f1cf303a72a40641d1e044122b0R5. And a few of other tests in that file are present. lix seems to have its own regression tests for that bug as well: https://git.lix.systems/lix-project/lix/commit/62ee2aea297528568098bae103e9a3af7658b4b5.

I'm wondering that maybe instead of adding tests for chroot store to nixpkgs, we should add more tests for chroot store to nix. It would be nice to ensure that nixpkgs works correctly with chroot stores, but checking every package would be infeasible. If we assume good tests coverage in upstream, then I'm not sure if tests in nixpkgs would be very helpful?

How much helpful the tests in nixpkgs would be boils down to how many differences between non-chroot and chroot stores are present in nix language runtime API. I couldn't find any, but I'm not competent enough to feel confident about that. But if the nix goal is to completely hide away from runtime that chroot store is used, then in my opinion there's no need for tests covering chroot store in nixpkgs.

Detecting divergences between nix and lix in my opinion doesn't belong to nixpkgs, but either lix or a separate project. I think it would be helpful if both nix and lix had a common set of tests, if that's already not the case.
