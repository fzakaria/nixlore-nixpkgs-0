From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Wed, 01 Jul 2026 14:19:00 +0000
Message-ID: <537433.c4856115585@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-4856115585
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this referring to your `buildRustCrate` PR that is already up or does `rustPlatform.buildRustPackage` also currently not work? `buildRustCrate` is only needed for `crate2nix` projects, which do not exist inside nixpkgs (anymore). If `rustPlatform.buildRustPackage` needs further investigation I'd be happy to help.

I haven't even tried `buildRustPackage` yet! My set-up is crate2nix and `buildRustCrate`-based and it's my 'if this moderately complicated thing works, the whole thing probably works' smoke test, so I'm noticing problems there first.

The known Rust problems are to do with how rustc is using wasm-component-ld. The first problem is that it needs to be passed in as an input in the derivation (okay, fair enough, makes sense; one-line patch). But the second problem is that rustc invokes it differently to clang: wasm-component-ld is a pretty thin wrapper around wasm-ld and so needs to be able to find it; clang explicitly provides the a path to wasm-ld (on the command line), while rustc leaves wasm-component-ld to its own devices and then it can't find wasm-ld. I need to figure out the right way to make wasm-component-ld work in both contexts, or whether it should be wrapped before being provided to rustc, or what. Third problem is that I think rustc is bundling its own wasm-component-ld that gets used at runtime (the use in problem 1 is related to a build-time sanity check, I believe) but that's probably undesirable, for the same reason that Nixpkgs' rustc doesn't use the bundled lld; depending on how problem 2 gets solved, this may or may not be on the critical path.
