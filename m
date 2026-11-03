From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: build with 1.25 no longer static for aarch64-linux
Date: Tue, 03 Nov 2026 18:36:49 +0000
Message-ID: <465283.c6612364247@nixpkgs.nixlore.dev>
In-Reply-To: <465283@nixpkgs.nixlore.dev>
References: <465283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465283#issuecomment-6612364247
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it's a cross-compiling issue. `pkgsStatic.{treefmt,neo-cowsay}` gives a static binary on both aarch64-linux and x86_64-linux, but `pkgsStatic.pkgsCross.{aarch64-multiplatform,gnu64}.{treefmt,neo-cowsay}` give a dynamic one.

I suppose this is what this code was supposed to cover, but evidently it isn't working:
https://github.com/NixOS/nixpkgs/blob/8e258788b3d81436738feb2410e45aa63b64408e/pkgs/development/compilers/go/1.27.nix#L114-L119
