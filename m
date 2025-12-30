From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Tue, 30 Dec 2025 23:28:46 +0000
Message-ID: <475183.c3700841562@nixpkgs.nixlore.dev>
In-Reply-To: <475183@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#issuecomment-3700841562
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not looked too closely, but it seems like most of the `overrideAttrs` removed by 9e820555ecc2833b6dd817d9f05d40f547e69850 existed just to get access to `finalAttrs` and/or `prevAttrs`.

Would making `mkJetbrainsProduct` fix-point args compatible solve this more cleanly (e.g. using [`lib.extendMkDerivation`](https://nixos.org/manual/nixpkgs/stable/#chap-build-helpers-finalAttrs))?

I'm also not convinced that refactor needs to be part of this PR. It'd be great if the restructure and update-script changes could be a zero-rebuild PR, either by postponing unrelated refactors or by doing them separately first if they truly are needed.
