From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evcxr: fails at runtime with "error renaming libctx.dylib" on Darwin
Date: Sat, 13 Dec 2025 16:32:53 +0000
Message-ID: <470474.c3649595662@nixpkgs.nixlore.dev>
In-Reply-To: <470474@nixpkgs.nixlore.dev>
References: <470474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470474#issuecomment-3649595662
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm actually also seeing this with a cargo-installed version, so seems less like an issue with nix.
```console
$ cargo install --locked evcxr_repl --force          
$ ~/.cargo/bin/evcxr --version
evcxr_repl 0.21.1
$ ~/.cargo/bin/evcxr <<<'println!("{}", String::from("foo") + "bar");'
Welcome to evcxr. For help, type :help
Error: Error renaming '"/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/.tmpVUYQIH/target/aarch64-apple-darwin/debug/deps/libctx.dylib"' to '"/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/.tmpVUYQIH/target/aarch64-apple-darwin/debug/deps/libcode_1.dylib"': No such file or directory (os error 2)
```
Also, running on master seems broken even on nixos, complaining about mold. Perhaps I should start a new issue?
```
$ nix run -i github:nixos/nixpkgs/2e0977107afca75db2966c059105370da3c71da5#evcxr
Welcome to evcxr. For help, type :help
>> println!("{}", String::from("foo") + "bar");
Error: Compilation failed, but no parsable errors were found. STDERR:
mold: fatal: unknown command line option: -run

STDOUT:
```
