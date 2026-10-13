From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-10-08
Date: Tue, 13 Oct 2026 00:59:38 +0000
Message-ID: <571813.c6135749150@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813#issuecomment-6135749150
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] [`crubit`](https://github.com/NixOS/nixpkgs/blob/fe81e6243f9c023c0391c586203471af7cc9c488/pkgs/applications/networking/browsers/chromium/common.nix#L209-L250) (dependency of chromium) fails to build.
  https://hydra.nixos.org/build/348662199/step/4/log
  This is presumably a result of the Rust 1.99.0 upgrade changing internal compiler APIs, as crubit links to internal rustc crates (`feature(rustc_private)`). Maybe needs https://chromium.googlesource.com/external/github.com/google/crubit.git/+/943b515b25ca3868050b3ea3410b0b979ccc28a2? This will block nixos-unstable once staging-next is merged.
  Maintainers: @networkException @emilylange
  
  https://github.com/NixOS/nixpkgs/pull/573848
