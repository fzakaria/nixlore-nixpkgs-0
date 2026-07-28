From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Tue, 28 Jul 2026 07:49:10 +0000
Message-ID: <537433.c5101410998@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-5101410998
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of my above understanding was wrong but I think I'm getting closer to figuring out the right way to do this.

- rustc's bundled wasm-component-ld is playing no role in anything.

- The big issue as I presently understand it is that Nixpkgs' bintools naturally and understandably prefixes the tools' names with the platform triple, but rustc doesn't look for prefixed tools (e.g., `wasm32-wasip2-wasm-ld` vs `wasm-ld`); on the other hand, clang does look for prefixed tools. I think cross-compiling Rust in Nixpkgs basically only works by accident: rustc is finding the unprefixed host tools and LLVM's toolchain is multi-target; this is breaking for wasip2 ([and wasip1, in fact](https://nixos.org/manual/nixpkgs/stable/#compiling-wasm32-wasip1-package)) because wasm-ld and wasm-component-ld aren't in the host bintools to be stumbled upon. wasm-component-ld also has no logic to look for prefixed versions, so if `--wasm-ld-path` isn't used (clang uses it; rustc doesn't) it also runs into trouble.

- Need to iron out what the `config` triple ought to actually be. Setting it to `wasm32-wasip2` seems to work, but it's annoyingly not parallel with the others.

- Still concern about how to correctly wrap wasm-component-ld and wasm-ld. clang goes looking for a wasm-ld to pass to wasm-component-ld with `--wasm-ld-path`, and it'll find a _wrapped_ one; if wasm-component-ld itself is wrapped, this means double wrapping and double injection of `NIX_LDFLAGS`. rustc leaves wasm-component-ld to its own devices to look for one itself. Not wrapping wasm-component-ld is an option, but this means not being able to use `NIX_LDFLAGS` as a mechanism to pass wasm-component-ld-specific options.

The present state of the PR is a hack, but it seems to work and removes the need for the downstream hack of injecting the linker in derivations.
