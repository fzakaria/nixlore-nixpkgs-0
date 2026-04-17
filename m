From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.94.1 -> 1.95.0
Date: Fri, 17 Apr 2026 22:18:10 +0000
Message-ID: <510674.c4271646982@nixpkgs.nixlore.dev>
In-Reply-To: <510674@nixpkgs.nixlore.dev>
References: <510674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510674#issuecomment-4271646982
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build flags might differ in some way or another but darwin is a black box for me so I don't know. 

I managed to get the build to work on my `x86_64-darwin` WM with the order of the flags changed. Changes are on a [separate branch](https://github.com/arehtyH/nixpkgs/tree/fix/rust). It feels very hacky right now though. 
```sh
substituteInPlace vendor/tikv-jemalloc-sys-0.6.1*/.cargo-checksum.json \
  --replace-fail '4b8ab07fb8b0f7d3d7d65aa4765e8d63935187f205b64905ca34b4875bc347e4' \
    'e5ba96dd0be670a71a700295eb2658b529c954b7023a2c0eab1dd4d084573949'
substituteInPlace vendor/tikv-jemalloc-sys-0.6.1*/build.rs \
  --replace-fail '{orig_makeflags} {makeflags}' '{makeflags} {orig_makeflags}'
```
