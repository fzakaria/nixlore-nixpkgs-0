From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Fri, 05 Jun 2026 10:58:59 +0000
Message-ID: <528074.rc3362182351@nixpkgs.nixlore.dev>
In-Reply-To: <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev> <528074.patch.b4e0d9b9dbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#discussion_r3362182351
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rustc-chain.nix b/pkgs/development/compilers/rust/make-rustc-chain.nix
> @@ -0,0 +1,166 @@
> [...]
> +#     no rustc-dev); only the final link does the full build.
> +#
> +# `mrustcStage0` must be an attrset `{ rustc; cargo; }` exposing rustc 1.90.0 and
> +# a matching cargo (e.g. `{ rustc = mrustc-bootstrap; cargo = mrustc-bootstrap; }`,
> +# since that derivation provides both `bin/rustc` and `bin/cargo`).
> +#
> +# The whole chain builds on LLVM 21, which matches rustc 1.90–1.96 and is the
> +# Nixpkgs default `llvmPackages`. x86_64-linux only (matches mrustc).

I think I'd like a bit more expansion on "x86_64-linux only". It seems to me that it should -- at least in theory -- be possible to use this toolchain to compile an x86_64-linux rust compiler without the rust binary bootstrap, and then use that compiler to cross-compile rust compilers for other platforms, meaning we can avoid binary-bootstrap of rust anywhere that cross-compilation works.

I don't think that cross-compilation work needs to happen here, to be clear! But I'd like this comment to either (a) make it explicit that "x86_64-linux only" means the scheme I've explained above is impossible, and why, or (b) make it explicit that we're _currently_ restricted to using this toolchain on x86_64-linux because that's what mrustc supports, but future work could potentially lift that restriction.
