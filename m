From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Fri, 09 Oct 2026 17:00:43 +0000
Message-ID: <496059.c6085479248@nixpkgs.nixlore.dev>
In-Reply-To: <496059@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#issuecomment-6085479248
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the packages to 1.2.0, the latest release ATM.

And after bouncing off it a bunch of times, figured out the only, AFAIK, blocker:

> During compilation, this is full of warnings like this:
> 
> ```
> warning: compiler_builtins@0.1.160: Warning: supplying the --target x86_64-unknown-windows-gnu != x86_64-uefi argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
> ```
> 
> Why are they safe to ignore?

Rust UEFI target predates LLVM's so cc-rs has a workaround that rewrites `x86_64-unknown-uefi` to `x86_64-unknown-windows-gnu` when calling clang.  
See https://github.com/rust-lang/cc-rs/pull/623 and https://github.com/rust-lang/cc-rs/pull/1264

There's a PR open to fix it in cc-rs but it has been pending for a while: https://github.com/rust-lang/rust/pull/132570  
I added a workaround in [pkgs/development/compilers/rust/rustc.nix](https://github.com/ThinkChaos/nixpkgs/blob/6f9ba8facf8971c9010d0a558420bb1ad3723c3c/pkgs/development/compilers/rust/rustc.nix#L110-L124)
