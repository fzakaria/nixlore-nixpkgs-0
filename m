From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Mon, 23 Feb 2026 15:07:48 +0000
Message-ID: <463720.r3841639011@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#pullrequestreview-3841639011
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently, the packages need to provide these three lines to work

```nix
cargoBuildFlags = [ "--target wasm32-wasip1" ];
env.RUSTFLAGS = "-C linker=wasm-ld";
nativeBuildInputs = [ buildPackages.lld ];
```

It is definitely a blocker. But I successfully packaged a dozen plugins, so the code works.
