From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-nextest
Date: Mon, 27 Oct 2025 17:01:43 +0000
Message-ID: <456113.c3452390601@nixpkgs.nixlore.dev>
In-Reply-To: <456113@nixpkgs.nixlore.dev>
References: <456113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456113#issuecomment-3452390601
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on my aarch64-darwin machine however:

```sh
$ z $(mktemp -d)
$ jj git clone gh:oxidecomputer/usdt --depth 1
Fetching into new repo in "/private/var/folders/h5/_cbh8x1x4yd1nc64x4xggwsm0000gn/T/tmp.R6Ddt7GeRL/usdt"
...
Added 140 files, modified 0 files, removed 0 files
$ nix shell nixpkgs#cargo
$ cargo --version
cargo 1.89.0 (c24e10642 2025-06-23)
$ cd usdt
$ cargo build
Compiling unicode-ident v1.0.18
...
Finished `dev` profile [unoptimized + debuginfo] target(s) in 6.62s
```

(i'm on nixpkgs-unstable though, which has cargo v1.89...iirc 25.05 has 1.86 and the MSRV was bumped, i'm not sure if that's the issue)
