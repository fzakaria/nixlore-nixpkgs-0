From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdr10plus_tool: 1.7.0 -> 1.7.1
Date: Sat, 19 Jul 2025 08:12:43 +0000
Message-ID: <426181.c3092145741@nixpkgs.nixlore.dev>
In-Reply-To: <426181@nixpkgs.nixlore.dev>
References: <426181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426181#issuecomment-3092145741
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The minimum Rust version to build `hdr10plus_tool` is 1.85.0.

as I said nixpkgs has cargo 1.88.0 at the moment.

```
Running phase: buildPhase
Error: CliError { error: Some(failed to parse manifest at `/tmp/tmp.YYJj6b1GR2/source/Cargo.toml`

Caused by:
    feature `edition2024` is required
    
    The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.79.0).
    Consider adding `cargo-features = ["edition2024"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.
    See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.
    ), exit_code: 101 }
Running phase: checkPhase
Error: CliError { error: Some(failed to parse manifest at `/tmp/tmp.YYJj6b1GR2/source/Cargo.toml`

Caused by:
    feature `edition2024` is required
    
    The package requires the Cargo feature called `edition2024`, but that feature is not stabilized in this version of Cargo (1.79.0).
    Consider adding `cargo-features = ["edition2024"]` to the top of Cargo.toml (above the [package] table) to tell Cargo you are opting in to use this unstable feature.
    See https://doc.rust-lang.org/nightly/cargo/reference/unstable.html#edition-2024 for more information about the status of this feature.
    ), exit_code: 101 } 

❯  ls
assets  Cargo.lock  Cargo.toml  hdr10plus  LICENSE  README.md  src  tests

❯  cargo --version
cargo 1.88.0 (873a06493 2025-05-10)
```

If it's not clear, `hdr10plus_tool` builds perfectly fine, but `hdr10plus` the library does not build.

https://github.com/quietvoid/hdr10plus_tool/tree/main/hdr10plus

What we are running during buildPhase:

https://github.com/NixOS/nixpkgs/blob/6e987485eb2c77e5dcc5af4e3c70843711ef9251/pkgs/by-name/hd/hdr10plus/package.nix#L73
