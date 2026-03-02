From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: use bundled clang and ld.lld
Date: Mon, 02 Mar 2026 17:51:37 +0000
Message-ID: <457058.c3985947568@nixpkgs.nixlore.dev>
In-Reply-To: <457058@nixpkgs.nixlore.dev>
References: <457058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457058#issuecomment-3985947568
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow response.

> As far as I understand, `wrapCCWith` and `wrapBintoolsWith` lets me use custom compiler versions at compile-time, whereas elan (like rustup) needs to download and patch the binaries at run-time, i.e. when the user executes the `elan` command in their terminal.
>
> If there's some proper way of patching binaries at _runtime_ that doesn't involve hackily accessing and using the patch scripts, I'd be interested. Sorry if your suggestion is exactly that and I misunderstood.

You can, if necessary, pass it a fake path that you then substitute at runtime. The current Swift build does this. It’s extremely hacky, but the current approach is unmergeable. You can also, if you really must, copy the wrapper scripts into the package – but they will of course inevitably drift and may break over time.

If a custom Clang and LLD build are necessary here, is it possible to use them unpatched? Or wrap them only minimally to make the basic functionality work?

Honestly, my feeling is that something more like [rust-overlay](https://github.com/oxalica/rust-overlay) would be a better way to provide these binary Lean packages on NixOS, and if you want to use `elan` directly then you can set up `nix-ld` or use an FHS environment. But the main blocker here is just the `by-name` requirements, rather than how hacky the solution is.
