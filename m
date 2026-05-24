From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 24 May 2026 21:49:56 +0000
Message-ID: <513735.c4530056742@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#issuecomment-4530056742
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @dzmitry-lahoda,
> 
> I am aware that Pull Requests consisting of several interconnected commits is allowed, my suggestion was more about the process, to make review and tests easier.
> 
> This branch attacks two different issues: aarch64 compatibility and the Unsloth CLI. I understand that the first is a pre-requirement for you to use the second, but also believe it would be easier for reviewers and testers to separate th two.
> 
> The Unsloth CLI (AGPLv3) and platform (AGPLv3) both depend on the Unsloth library, and having each package install a different version of `python3Packages.unsloth` does not make sense to me.
> 
> Hence my suggestion to split in two Pull Requests for easier merging and review:
> 
>     1. aarch64 fixes
> 
>     2. unsloth-cli (optionally also the platform), in a coherent way.
> 
> 
> --
> 
> I have a [draft branch that packages the CLI and Platform](https://github.com/NixOS/nixpkgs/compare/master...hoh:nixpkgs:unsloth-add-cli-platform), where I use the following file structure:
> 
> ```
> pkgs/development/python-modules/unsloth/cli.nix
> pkgs/development/python-modules/unsloth/default.nix
> pkgs/development/python-modules/unsloth/studio.nix
> ```
> 
> That structure seems to make more sense to me, but more experienced contributors may disagree.

The only thing I disagree IMHO is that I would prefer the cli and studio packages to be separate in by-name, as it doesn't really follow the traditional pattern of by-name.
