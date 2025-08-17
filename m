From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: enable separateDebugInfo (on non-static builds)
Date: Sun, 17 Aug 2025 19:32:03 +0000
Message-ID: <433603.c3194604706@nixpkgs.nixlore.dev>
In-Reply-To: <433603@nixpkgs.nixlore.dev>
References: <433603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433603#issuecomment-3194604706
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need a Mac to eval on for darwin. As long as you're not building, you can just do `--argstr system aarch64-darwin` etc.

> i would expect the hash for darwin builds to not change by this PR -- because of how [stdenv gates `separateDebugInfo`](https://github.com/NixOS/nixpkgs/blob/7198fdca2dfb2a9944cf126205c0c1f45089fc02/pkgs/stdenv/generic/make-derivation.nix#L327) to only Linux systems.

I think stdenv needs something like `separateDebugInfo = separateDebugInfo'` - aka, I think what's happening is, that the value for `separateDebugInfo'` is different and used for all the conditionals in that file - but the raw value of `separateDebugInfo` is still passed on to the builder. At least that's what it looks like to me at first glance. That raw value would then change for the darwin builds here. Not sure why that would cause a build failure, but it would at least explain the rebuilds.
