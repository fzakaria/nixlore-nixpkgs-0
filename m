From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/account-utils: Error message displayed on login
Date: Tue, 08 Sep 2026 22:11:24 +0000
Message-ID: <554085.c5592560107@nixpkgs.nixlore.dev>
In-Reply-To: <554085@nixpkgs.nixlore.dev>
References: <554085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554085#issuecomment-5592560107
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying what I said on matrix:

This problem is general; because `nsncd` isn't used for shadow, that means pretty much everything is always broken if it needs shadow on NixOS. The nice thing about this is that *very little* actually needs shadow; it's basically just `unix_chkpwd`, or `pwaccessd` for account-utils. So it's super easy to just fix with `LD_LIBRARY_PATH`.

There's a couple things about this that are cringeworthy in general, but I think in this case actually completely fine.

1. `LD_LIBRARY_PATH` is usually undesirable because it's generally an impurity and also because it's a source of ABI bugs. But these concerns don't matter in this case. For these specific applications (`unix_chkpwd` and `pwaccessd`), we'd be fixing this var to a determined value rather than a runtime impurity, and that value will be based on the same nixpkgs / glibc so there's no ABI issue.
2. This has to be explicitly applied to every app that needs shadow. But I think that just... doesn't matter. Normally something that has to be applied whack-a-mole like that kinda sucks, but in this case there's just *not much* that cares about shadow. I think the whack-a-mole is just not going to be a regular problem.

For something rpath-based, I think @Skyb0rg007 is unfortunately right that it would need to be something like `/run/nss/lib` or something [they mentioned that path on matrix], because rebuilding stuff when the user adds NSS modules sucks. But I think that's essentially the same tradeoffs: a fixed non-impurity only relevant to the explicit set of things that we add it to.

As for the concern you mentioned about keeping it working on non-nixos systems: It already doesn't, I assume, right? Or, rather, I assume it works for `/etc/shadow` but not for any shadow entries from NSS modules, since the nixpkgs glibc won't know to load those NSS modules from the host FHS? In fact, if other distros don't ship ns(n)cd, it's probably not just shadow that's not working with nixpkgs' account-utils. Adding systemd to the rpath of our build is not an actual solution because that's only one possible NSS module.
