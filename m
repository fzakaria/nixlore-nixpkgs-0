From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0-unstable-2025-07-21 -> 0-unstable-2025-07-30
Date: Wed, 30 Jul 2025 12:34:25 +0000
Message-ID: <429555.c3136112939@nixpkgs.nixlore.dev>
In-Reply-To: <429555@nixpkgs.nixlore.dev>
References: <429555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429555#issuecomment-3136112939
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on aarch64-darwin, but that's not new.

```
>   = note: some arguments are omitted. use `--verbose` to show all linker arguments
>   = note: Undefined symbols for architecture arm64:
>             "typeinfo for js::BaseProxyHandler", referenced from:
>                 typeinfo for ForwardingProxyHandler in libmozjs_sys-eae6f61bd58e55a8.rlib(702045c0c9daef17-jsglue.o)
>             "typeinfo for js::Wrapper", referenced from:
>                 typeinfo for WrapperProxyHandler in libmozjs_sys-eae6f61bd58e55a8.rlib(702045c0c9daef17-jsglue.o)
>           ld: symbol(s) not found for architecture arm64
>           clang: error: linker command failed with exit code 1 (use -v to see invocation)
>
>
> warning: servoshell@0.0.1: Inherited flag "-fno-omit-frame-pointer" is not supported by the currently used CC
> warning: servoshell@0.0.1: Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
> warning: servoshell@0.0.1: Could not generate git version information: "fatal: not a git repository (or any of the parent directories): .git\n"
> error: could not compile `servoshell` (bin "servo") due to 1 previous error
For full logs, run 'nix log /nix/store/pwk1l722kxyxlcyjadl043afg4dzlc4f-servo-0-unstable-2025-07-30.drv'.
