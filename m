From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Wed, 04 Mar 2026 04:05:40 +0000
Message-ID: <496059.c3995126410@nixpkgs.nixlore.dev>
In-Reply-To: <496059@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#issuecomment-3995126410
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are they safe to ignore?

This is more of an educated guess at this point, but I believe `--target x86_64-unknown-windows-gnu` is what rustc uses internally to cross compile its compiler builtins when building a UEFI compiler, so it's expected to see it there.  
I'll have to dig into it more to be sure, but this issue seems to confirm it: https://github.com/rust-lang/rust/issues/118184

I believe this is where we tell rustc to use the wrapped compiler: https://github.com/NixOS/nixpkgs/blob/107512e837b0123aa0956d6b5bbdce5293c6ccab/pkgs/development/compilers/rust/rustc.nix#L183
We could potentially change that to the unwrapped version, or conditionally silence the warning via `NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING=1`, but I definitely don't understand all the repercussions that would have.
