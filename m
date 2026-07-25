From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Sat, 25 Jul 2026 02:24:24 +0000
Message-ID: <537781.c5076411068@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5076411068
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

triaging so far:
regressions: https://hydra.nixos.org/eval/1827528?compare=1827417#tabs-now-fail
nix-review-tools report: [report-2026-07-25.html](https://github.com/user-attachments/files/30382325/report-2026-07-25.html), [report-2026-07-27.html](https://github.com/user-attachments/files/30435974/report-2026-07-27.html)

top failures, failure counts are as of when we downloaded the eval above. items are checked if we have some sort of nixpkgs-side fix for it, merged or otherwise:
- [x] [`apache-orc`](https://hydra.nixos.org/build/339162714) (1190): https://github.com/NixOS/nixpkgs/pull/545413
- [x] [`ucx`](https://hydra.nixos.org/build/339234842) (598): #548291
- [x] [`texlive-bin-big-2025`](https://hydra.nixos.org/build/339248774/nixlog/1) (435): #545828
- [x] [`_7zz`](https://hydra.nixos.org/build/339161854) (161): #551961
- [x] [`pagmo2`](https://hydra.nixos.org/build/339249637) (153): #558092
- [x] ~[`linuxKernel.kernels.linux_5_15.x86_64-linux`](https://hydra.nixos.org/build/339185926) (114)~: see below, dram got the fix commit queued for 5.10.y/5.15.y upstream. edit: haven't tested again, but looks like the fix commits made it onto the branches.
- [x] ~[`linuxKernel.kernels.linux_5_10.x86_64-linux`](https://hydra.nixos.org/build/339185914) (107)~: ^
- [x] [`taskflow`](https://hydra.nixos.org/build/339231018) (101): #552472
- [x] [`onnxruntime`](https://hydra.nixos.org/build/339249361) (78): TODO. channel blocker via firefox. looks like some folks from gentoo reported this upstream as https://github.com/microsoft/onnxruntime/issues/28664, potential thing there about protobuf ABI mismatch (but both seem to be building with C++20…).
- [x] [`python314Packages.pyqt6`](https://hydra.nixos.org/build/339258981) (65): #558075
- [x] [`dart`](https://hydra.nixos.org/build/339167126) (62): #546436
- [x] [`hm`](https://hydra.nixos.org/build/339181152) (51): #546459
- [x] [`binaryen`](https://hydra.nixos.org/build/339164126) (49): fixed by gcc 16.2
- [x] `orc` on i686-linux ([log](https://hydra.nixos.org/build/339264772/step/20/log)) (42)
- [x] [`uhd`](https://hydra.nixos.org/build/339234888) (29): 4.11.0.0-rc1 changelog claims better support for gcc 16, but we haven't tested this
  https://github.com/NixOS/nixpkgs/pull/566730
- [x] [`octomap`](https://hydra.nixos.org/build/339195755) (24): #547034
- [ ] [`haskell.compiler.ghc948`](https://hydra.nixos.org/build/339173360) (24)

…and many other smaller ones

top flakes: [`python314Packages.paho-mqtt`](https://hydra.nixos.org/build/339220376) (1230), [`python313Packages.syrupy`](https://hydra.nixos.org/build/339254954) (208), [`python314Packages.sanic`](https://hydra.nixos.org/build/339259453) (84), [`mailutils`](https://hydra.nixos.org/build/339190261) (83), [`python313Packages.paho-mqtt`](https://hydra.nixos.org/build/339209536) (34), [`nodejs-slim_26`](https://hydra.nixos.org/build/339248966) (29)

other important failures:
- [x] bootstrap tools (many on https://hydra.nixos.org/build/339264755#tabs-constituents): https://github.com/NixOS/nixpkgs/pull/545658
