From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: fails to build on aarch64-darwin
Date: Fri, 05 Sep 2025 09:17:52 +0000
Message-ID: <440343.c3257666852@nixpkgs.nixlore.dev>
In-Reply-To: <440343@nixpkgs.nixlore.dev>
References: <440343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440343#issuecomment-3257666852
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > can't reproduce. what do your flake inputs look like?
> 
> [@fmbearmf](https://github.com/fmbearmf), thanks for checking on your side.
> 
> Please see https://github.com/sheeeng/nix to reproduce this issue.
> 
> Also, reported to [libuv/libuv#4880](https://github.com/libuv/libuv/issues/4880).

can you try pinning your nixpkgs version to the nixpkgs-unstable branch instead of nixos-unstable?

```
$ nix flake check --print-build-logs
warning: updating lock file "~/flake.lock":
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/d0fc30899600b9b3466ddb260fd83deb486c32f1?narHash=sha256-rw/PHa1cqiePdBxhF66V7R%2BWAP8WekQ0mCDG4CFqT8Y%3D' (2025-09-02)
  → 'github:nixos/nixpkgs/c6a788f552b7b7af703b1a29802a7233c0067908?narHash=sha256-6n/n1GZQ/vi%2BLhFXMSyoseKdNfc2QQaSBXJdgamrbkE%3D' (2025-09-03)
statix.toml>
taplo.toml>
treefmt.toml>
treefmt-check> treefmt v2.3.1ERRO formatter | just: failed to apply with options '[-euc for f in "$@"; do
treefmt-check>   /nix/store/v1qkql9pcw7l3ywq3g4l664cxqry6agp-just-1.42.4/bin/just --fmt --unstable --justfile "$f"
treefmt-check> done
treefmt-check>  --]': exit status 1
treefmt-check>
treefmt-check> error: Recipe attribute `doc` first used on line 276 is duplicated on line 277
treefmt-check>    ——▶ justfile:277:2
treefmt-check>     │
treefmt-check> 277 │ [doc('Build darwin configuration without switching')]
treefmt-check>     │  ^^^
treefmt-check>
treefmt-check> traversed 201 files
treefmt-check> emitted 130 files for processing
treefmt-check> formatted 129 files (2 changed) in 484ms
treefmt-check> Error: failed to finalise formatting: formatting failures detected
```

I built your config locally and got to there when I pinned your Nixpkgs input to Nixpkgs-unstable.
