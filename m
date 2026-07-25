From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Sat, 25 Jul 2026 20:54:21 +0000
Message-ID: <542722.c5080538437@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5080538437
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli I made `GIT_TREE_DIRTY` overridable from the `make` invocation, and also added direct Nix support in this PR: [GlasgowEmbedded/glasgow#1205](https://github.com/GlasgowEmbedded/glasgow/pull/1205)
> 
> This not only frees you from the need to add a wrapper file to inject all the FPGA tools, but also makes startup quite a bit faster by not calling `tool --version` for every tool on every invocation and also hashing their binaries and data files.

I don't understand how `toolchain_nix.txt` (https://github.com/GlasgowEmbedded/glasgow/pull/1205/changes#diff-f76495fcf303ddec353f1ff438e1bd921772ab4ba1bed9ee0204335c6d7fdf95) is supposed to work.

Am I as a packager supposed to write this file, instead of setting these env vars in the wrapper? Why would this be preferrable over the wrapper, or baking in absolute paths somewhere?

~~We can't use the file as-is, these store paths are architecture and nixpkgs revision specific.~~
I see, the paths are just example paths in comments. So you're saying we should write a text file like that?
