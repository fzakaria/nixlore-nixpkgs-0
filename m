From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Pass `env.RUSTFLAGS` only when specified or needed to fix builds
Date: Mon, 24 Nov 2025 23:10:54 +0000
Message-ID: <464707.c3573095408@nixpkgs.nixlore.dev>
In-Reply-To: <464707@nixpkgs.nixlore.dev>
References: <464707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464707#issuecomment-3573095408
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird I just noticed that the package is an ou-of-tree NUR package. Is the shadowing mechanism part of the package definition or part of the rustc behavior?

I'm fairly confident it's a rustc behaviour, but I'm not sure how to fully confirm that.

The environment variable is not specific to the package, but for compiling to windows, see https://github.com/NixOS/nixpkgs/issues/139966#issuecomment-1385222547. However in that issue it looks like people are compiling a package to only a single platform, while for `mint-mod-manager` most of it is compiled to x86_64-linux, and a crate gets compiled to windows. (This half cross compilation is necessary, because the binary of the package runs on Linux, but it creates a Windows DLL that will be injected to the game, which is usually running with Steam Proton.)
