From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.idea: overriding vmopts no longer works
Date: Mon, 07 Sep 2026 20:10:40 +0000
Message-ID: <560819.c5575223025@nixpkgs.nixlore.dev>
In-Reply-To: <560819@nixpkgs.nixlore.dev>
References: <560819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560819#issuecomment-5575223025
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked at the exact codepath, but IIRC `.override` is implemented by the last `callPackage`, `callPackages`, or `makeOverridable` to be applied to the derivation.

It's likely that in cleaning up how packages are called, we changed which implementation of `override` makes it into the final package set. Hopefully we're now overriding the actual package args, rather than the args passed to the entire package set or a specific build helper.

If so, and we want this to be an override argument on each package, then we need to explicitly add a `vmopts` set-pattern attribute to each packages' args and then wire that down to whatever helper uses it.

Alternatively, maybe it makes sense to make `vmopts` overridable as a drv-attr (via `overrideAttrs` and `finalAttrs`), if it isn't already?
