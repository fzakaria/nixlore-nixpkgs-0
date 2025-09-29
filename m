From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: support cross compilation
Date: Mon, 29 Sep 2025 16:54:36 +0000
Message-ID: <447041.c3348055268@nixpkgs.nixlore.dev>
In-Reply-To: <447041@nixpkgs.nixlore.dev>
References: <447041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447041#issuecomment-3348055268
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying some `aarch64` cross from an `x86_64` host and `qtdeclarative` seems to be trying to exec aarch64 binaries during the build:

```
$ nix build github:nixos/nixpkgs/eb6578e1e620b38094b9be8a6cd42c01996d7c81#pkgsCross.aarch64-multiplatform.qt6.qtdeclarative
rror: builder for '/nix/store/8w6xb1vfnxxqk7iakrjjml4bgnbi548l-qtdeclarative-aarch64-unknown-linux-gnu-6.9.2.drv' failed on remote builder;
       last 25 log lines:
       > FAILED: [code=126] src/quick/.qsb/scenegraph/shaders_ng/32bitcolortext.frag.qsb.mv2qsb /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/32bitcolortext.frag.qsb.mv2qsb
       > cd /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick && /nix/store/z7qfk0gx54ljnhsynv890522hx0d8dnv-qtshadertools-aarch64-unknown-linux-gnu-6.9.2/bin/qsb --glsl 330,300es --hlsl 61 --msl 21 --view-count 2 -b -O -s -o /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/32bitcolortext.frag.qsb.mv2qsb /build/qtdeclarative-everywhere-src-6.9.2/src/quick/scenegraph/shaders_ng/32bitcolortext.frag --depfile /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/32bitcolortext.frag.qsb.mv2qsb.d && /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E cmake_transform_depfile Ninja gccdepfile /build/qtdeclarative-everywhere-src-6.9.2 /build/qtdeclarative-everywhere-src-6.9.2/src/quick /build/qtdeclarative-everywhere-src-6.9.2/build /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/32bitcolortext.frag.qsb.mv2qsb.d /build/qtdeclarative-everywhere-src-6.9.2/build/CMakeFiles/d/abc0d9f3021bed97a0d63c3b0019b6ad666543aea1f67412160ebe8a20ad1f43.d
       > sh: line 1: /nix/store/z7qfk0gx54ljnhsynv890522hx0d8dnv-qtshadertools-aarch64-unknown-linux-gnu-6.9.2/bin/qsb: cannot execute binary file: Exec format error
       > [5/3327] Generating .qsb/scenegraph/shaders_ng/8bittextmask.frag.qsb
       > FAILED: [code=126] src/quick/.qsb/scenegraph/shaders_ng/8bittextmask.frag.qsb /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/8bittextmask.frag.qsb
       > cd /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick && /nix/store/z7qfk0gx54ljnhsynv890522hx0d8dnv-qtshadertools-aarch64-unknown-linux-gnu-6.9.2/bin/qsb --glsl 100es,120,150 --hlsl 50 --msl 12 -b -O -s -o /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/8bittextmask.frag.qsb --depfile /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/8bittextmask.frag.qsb.d /build/qtdeclarative-everywhere-src-6.9.2/src/quick/scenegraph/shaders_ng/8bittextmask.frag && /nix/store/2lrbixyw95bjg0x1aav648r0h0zsj2jl-cmake-4.1.1/bin/cmake -E cmake_transform_depfile Ninja gccdepfile /build/qtdeclarative-everywhere-src-6.9.2 /build/qtdeclarative-everywhere-src-6.9.2/src/quick /build/qtdeclarative-everywhere-src-6.9.2/build /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick /build/qtdeclarative-everywhere-src-6.9.2/build/src/quick/.qsb/scenegraph/shaders_ng/8bittextmask.frag.qsb.d /build/qtdeclarative-everywhere-src-6.9.2/build/CMakeFiles/d/6e5ae92b78984239707dfd08b2956fcc6e84a3cc06b8d936240674636bd57c3c.d
```
