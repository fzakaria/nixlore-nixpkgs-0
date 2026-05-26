From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsi and dnst: NLNetLabs's command-line DNS utilities
Date: Tue, 26 May 2026 22:16:50 +0000
Message-ID: <521435.c4549495771@nixpkgs.nixlore.dev>
In-Reply-To: <521435@nixpkgs.nixlore.dev>
References: <521435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521435#issuecomment-4549495771
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] which is the authoritative source in this case.

Because the project README includes build instructions that pull from crates.io, I think it's clear that the GitHub site is *not* the authoritative source, and that crates.io is.

The project may start generating files (ex. for version information) and only publish those files on crates.io.
Using `fetchCrate` prevents that from being an issue for Nixpkgs, as we will be following the upstream's build instructions and not making up our own.

Edit: the Rust documentation in nixpkgs [here](https://github.com/NixOS/nixpkgs/blob/7e5ef69d1dab55c73324f9182bc91a7eea1994da/doc/languages-frameworks/rust.section.md) actually includes the use of `fetchCrate` for [broot](https://crates.io/crates/broot), which is a project [hosted on GitHub](https://github.com/canop/broot). I don't think using crates.io as the upstream source is an issue.
