From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-tuwunel: fix gcc & rustc leaking into closure
Date: Mon, 17 Nov 2025 13:01:44 +0000
Message-ID: <462394.c3541723699@nixpkgs.nixlore.dev>
In-Reply-To: <462394@nixpkgs.nixlore.dev>
References: <462394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462394#issuecomment-3541723699
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tuwunel writes crate compilation commands into the executable,
> leading to Nix picking up rustc & gcc as runtime dependencies
> https://github.com/matrix-construct/tuwunel/blob/728085bd1b5f7bfd7d3f87108eaa4b4d4d51f3e6/src/core/info/rustc.rs#L20
> https://github.com/matrix-construct/tuwunel/blob/728085bd1b5f7bfd7d3f87108eaa4b4d4d51f3e6/src/macros/mod.rs#L42

You're right about it being compilation commands.  Never mind what I said earlier about logging.

And the reason we see gcc in there is because gcc seems to still be the linker.  I expected this to have changed in [1.90](https://releases.rs/docs/1.90.0/) on x86-64, but it doesn't seem to have happened in nixpkgs.  So, I've added a todo item for myself in a couple of months to check that LLVM hasn't snuck into the closure.

Sizes measured with `nix path-info -Sh`:
Before: 1.9 GiB on both x86-64 and aarch64,
After:  199.6 MiB  on x86-64 and 208.5 MiB on aarch64.

NixOS tests passed locally.  I manually checked the `strings` output on x86-64 and aarch64.  I also upgraded my server and everything seems in order.
