From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-nextest
Date: Tue, 28 Oct 2025 18:16:06 +0000
Message-ID: <456113.c3457848771@nixpkgs.nixlore.dev>
In-Reply-To: <456113@nixpkgs.nixlore.dev>
References: <456113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456113#issuecomment-3457848771
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it clear to anyone why compiling cargo-nextest on darwin-aarch64 with cargo works but nix build doesn't?

Sandboxing. `dtrace` would normally be installed in `/usr/sbin` as part of Command Line Tools. This binary is not currently packaged in Nix, nor is it allowed as an impure dependency.

If you have sandboxing disabled, you can add `/usr/sbin` to `PATH` and get `cargo-nextest` to build:

```nix
cargo-nextest.overrideAttrs (prev: {
  preConfigure = ''
    export PATH="$PATH:/usr/sbin"
  '';
});
```
