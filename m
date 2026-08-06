From: "hectorgray" <hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Thu, 06 Aug 2026 15:08:29 +0000
Message-ID: <542871.c5206648960@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#issuecomment-5206648960
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

This landed in my `flake.lock` bump today. I got an error when my system tried to build `tidyverse` and I think this PR is related.

Replicated with the stock repo:
```
asus :: <main> nixos » nix build github:nixos/nixpkgs/nixos-unstable#rPackages.ps
error: output '/nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3' is not allowed to refer to the following paths:
         /nix/store/qrn789mrv652j7f5bcjp367npzpcyvdi-gcc-15.3.0

asus :: <main> nixos » git ls-remote https://github.com/nixos/nixpkgs nixos-unstable
b7c2ada94fe99c15b0dbcf4d11fd7850b957a436	refs/heads/nixos-unstable
```
With `ps` being in `tidyverse`'s closure.
