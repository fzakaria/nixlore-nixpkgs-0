From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: move switch inhibitors to Rust
Date: Thu, 10 Dec 2026 09:20:37 +0000
Message-ID: <599980.r6276968309@nixpkgs.nixlore.dev>
In-Reply-To: <599980@nixpkgs.nixlore.dev>
References: <599980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599980#pullrequestreview-6276968309
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210092037.ucrBJmzeGWPDrxPu0SOHndKbHdHdbfs9AAHlk4B9Bv8@z>

Changes requested.

> This means that you are just hard-coding one of the pre-switch checks into stc, right? And if I'm reading the diff correctly, you're also turning any other pre-switch check into dead code, by no longer passing the generated pre-switch check script to stc. I'd expect our switch tests to fail on this branch.
> 
> I'm not sure that this is a net benefit, stc is already a lot longer than I would like, and I think it's actually nice that we have a simple interface to write pre-switch checks outside of it. Unless you turn pre-switch checks into individual rust files that are then loaded into stc, I don't see the appeal of adding just one of them into stc in an ad-hoc way.

If you expect the tests to fail, you could try running `nixpkgs-review`. That said, you’re not entirely wrong—please @CathalMullan,  go ahead and add a few tests. You should include some for the Rust code itself; these would likely go into a `/test` folder alongside your source code. As for whether we need additional tests on the Nix side... not really. A few Rust tests should suffice.
