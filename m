From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsi and dnst: NLNetLabs's command-line DNS utilities
Date: Wed, 27 May 2026 06:26:33 +0000
Message-ID: <521435.c4551949361@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435#issuecomment-4551949361
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [..] which is the authoritative source in this case.
> 
> Because the project README includes build instructions that pull from crates.io, I think it's clear that the GitHub site is *not* the authoritative source, and that crates.io is.
> 
> The project may start generating files (ex. for version information) and only publish those files on crates.io.
> Using `fetchCrate` prevents that from being an issue for Nixpkgs, as we will be following the upstream's build instructions and not making up our own.
> 
> Edit: the Rust documentation in nixpkgs [here](https://github.com/NixOS/nixpkgs/blob/7e5ef69d1dab55c73324f9182bc91a7eea1994da/doc/languages-frameworks/rust.section.md) actually includes the use of `fetchCrate` for [broot](https://crates.io/crates/broot), which is a project [hosted on GitHub](https://github.com/canop/broot). I don't think using crates.io as the upstream source is an issue.

Right, however I ran a quick check through nixpkgs and found that 83% of rust packages fetch sources from github, 8% from crates.io, and the remaining ones use non-github forges and fetch from there. So 92% of rust derivations fetch their source from the git forge where development happens.

Crates.io archives also often lack tests and other files.

I see no reason here to diverge from the clear norm in this repo, fetchCrate is used when the actual source repo is for some reason not usable, which is not the case here.
