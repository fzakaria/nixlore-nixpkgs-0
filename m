From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus-bin: init at version 0.2025.08.23.bb6fd4e
Date: Fri, 17 Oct 2025 01:14:14 +0000
Message-ID: <452386.c3413427656@nixpkgs.nixlore.dev>
In-Reply-To: <452386@nixpkgs.nixlore.dev>
References: <452386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452386#issuecomment-3413427656
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this package needs [rustup with the right toolchain installed at runtime](https://github.com/verus-lang/verus/blob/main/INSTALL.md#4-install-the-correct-rust-toolchain), e.g.

```
verus: rustup not found, or not executable
verus needs a rustup installation
run the following command (in a bash-compatible shell) to install rustup:
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- --default-toolchain 1.88.0-x86_64-unknown-linux-gnu
or visit https://rustup.rs/ for more information
error: failed to execute rust_verify Os { code: 2, kind: NotFound, message: "No such file or directory" }
```

or with `rust_verify`.

```
./result/bin/rust_verify: error while loading shared libraries: librustc_driver-277627f6f3b9f29c.so: cannot open shared object file: No such file or directory
```

I have a [source build](https://github.com/stephen-huan/verus-flake) but verus requires rust 1.88.0 and z3 4.12.5 (current nixpkgs versions 1.89.0 and 4.15.3 respectively) and does not build with the latest versions. My flake uses [rust-overlay](https://github.com/oxalica/rust-overlay) to get the right rust toolchain which is not going to work in the context of nixpkgs.
