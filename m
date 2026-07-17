From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Fri, 17 Jul 2026 13:09:58 +0000
Message-ID: <540913.c5003617529@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-5003617529
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon Unfortunately, your comment is inaccurate and the change is (in principle) okay as is, though it is frankly incredible how much LLM generated drivel you are confronted with here…

* The comment in the header of `configuration-nix.nix` is a little inaccurate for how we are using the file(s) these days. `configuration-common.nix` should only contain temporary overrides. The flags best stay in `-nix` since they can be kept around indefinitely.
* `pandoc` and `pandoc-cli` are different packages and these flags do not exist for `pandoc` (`pkgs.pandoc` points to `pandoc-cli`).
* `overrideAttrs` shouldn't be used in `configuration-*.nix` under no circumstances as it doesn't compose with `overrideCabal` and thus causes confusing overrides. (Adding install check related arguments to `mkDerivation` and thus `overrideCabal` would be possible though.)

---

Overall, I think the test is a welcome addition, but since we are testing the default behavior, we shouldn't set the flags explicitly, ideally. I would prefer if someone investigated why Cabal no longer enables the lua flag by default (since this is a regression which may also affect other packages.)
