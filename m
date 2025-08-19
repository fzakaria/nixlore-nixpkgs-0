From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix `finalAttrs.doCheck` by explicitly setting doCheck to the conditional in mkDerivation
Date: Tue, 19 Aug 2025 16:30:21 +0000
Message-ID: <434550.c3201432067@nixpkgs.nixlore.dev>
In-Reply-To: <434550@nixpkgs.nixlore.dev>
References: <434550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434550#issuecomment-3201432067
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `finalAttrs.doCheck` does not include the conditionals in `mkDerivation` which disable `doCheck` on `!canExecute` cross.

Is it a longer term goal to update the implementation of `mkDerivation` to provide consistent handling of `doCheck` across different supported arguments (like attribute set and fixed point)?

> This is better than changing all `finalAttrs.doCheck` to `finalAttrs.finalPackage.doCheck` because it works without conditional `outputs` and it addresses the comment in `mkDerivation` about not using `doCheck = true`

By conditional `outputs`, do you mean entries in `outputs` which depend on `finalAttrs` or something else?

I wasn’t aware of the comment about `doCheck`: https://github.com/NixOS/nixpkgs/blob/145aee853b515c097a49afea2eec026db6aefc83/pkgs/stdenv/generic/make-derivation.nix#L320-L322

I’m not sure I understand it either. Is removal referring to `doCheck` (so tests would happen so long as `canExecute`) or the whole line (so `doCheck'` is gone and `doCheck` is used directly or potentially removed as well under the assumption we should always run tests, per https://github.com/NixOS/nixpkgs/blob/145aee853b515c097a49afea2eec026db6aefc83/pkgs/stdenv/generic/make-derivation.nix#L271-L273).

At any rate, if `doCheck = true` is an anti-pattern and people should be using the (far less ergonomic) `canExecute` pattern, is there a way to prevent usage of the anti-pattern or make it easier to do the right thing?
