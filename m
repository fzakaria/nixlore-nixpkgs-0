From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tree-sitter: fix webUISupport build for 0.26.x
Date: Tue, 19 May 2026 01:12:55 +0000
Message-ID: <521237.c4483594150@nixpkgs.nixlore.dev>
In-Reply-To: <521237@nixpkgs.nixlore.dev>
References: <521237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521237#issuecomment-4483594150
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the program downloads [`wasi-sdk`](https://github.com/WebAssembly/wasi-sdk) at runtime to build with WASM:
> 
> https://github.com/tree-sitter/tree-sitter/blob/cd5b087cd9f45ca6d93ab1954f6b7c8534f324d2/crates/xtask/src/build_wasm.rs#L407-L428
> 
> ```
> $ tree-sitter build --wasm
> Downloading wasi-sdk from https://github.com/WebAssembly/wasi-sdk/releases/download/wasi-sdk-29/wasi-sdk-29.0-arm64-macos.tar.gz...
>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
>                                  Dload  Upload  Total   Spent   Left   Speed
>   0      0   0      0   0      0      0      0                              0
> 100 106.1M 100 106.1M   0      0 16.93M      0   00:06   00:06         17.46M
> Extracting wasi-sdk to /Users/uncenter/.cache/tree-sitter/wasi-sdk...
> ```
> 
> Can we patch this out? Looks like wasi-sdk is "contains no compiler or library code itself; it uses git submodules to pull in the upstream Clang and LLVM tree, as well as the wasi-libc tree." @rvolosatovs mentioned in an issue that it is just a wrapper around [`wasi-libc`](https://github.com/WebAssembly/wasi-libc).

I'm aware of this issue, but I think it would be better as a separate issue.
