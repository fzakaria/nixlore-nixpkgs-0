From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: do not add the lib output to the RPATH
Date: Sun, 13 Sep 2026 13:06:05 +0000
Message-ID: <560170.c5653460494@nixpkgs.nixlore.dev>
In-Reply-To: <560170@nixpkgs.nixlore.dev>
References: <560170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560170#issuecomment-5653460494
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So https://github.com/NixOS/nixpkgs/pull/73803 was the PR initially introducing the second output. It was introduced to decrease closure sizes, as some extra support files in `$out/lib` contained linker flags which pulled in rustc and a bunch of other stuff.

But even back then the PR description mentions using `lib` is a bit weird. This is what's now causing us to undo / prevent things other setup hooks do.

Usually crates either produce `.dylib` files or binaries, the only case is where both are present is when a crate is mostly used as a library but also has some cli entrypoints. 

In an example crate2nix project, when building the CLI crate, the `lib` output is just a symlink to the `out` output (which contains the binary). So it's kinda pointless to have it in first place (and then the rpath entry from $out to $lib causes these to become a circular dep).

As it's not always possible to know at eval time if a crate has only library code or a CLI entrypoint, maybe we can just remove the symlink from $lib to $out (just add a placeholder `.keep` file as entirely empty store paths are disallowed), and then we'd also not have the issue with circular dependencies?

And maybe as a followup fix to make things less messy in the future is to put `.dylib` in `out`, and all binaries into a `bin` output (and don't use a `lib` one)? That should trip other assumptions in setup-hooks less.

@andir @lovesegfault opinions?
