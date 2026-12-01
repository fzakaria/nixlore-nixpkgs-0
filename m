From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scuba: remove pkgsStatic evaluation, to finalAttrs
Date: Tue, 01 Dec 2026 04:42:25 +0000
Message-ID: <590082.c7301014178@nixpkgs.nixlore.dev>
In-Reply-To: <590082@nixpkgs.nixlore.dev>
References: <590082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590082#issuecomment-7301014178
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, pkgsStatic should not affect nixpkgs evaluation time because it does not cause a new evaluation of nixpkgs. That is the whole point of the packageSets.

The entire point of pkgsStatic is to reinstantiate a new nixpkgs that is built statically with musl. The goal in the future is to ban referencing such package sets in the creation of derivations. The proper way of doing this is:

1. Create a package (without pkgsStatic!) of your Rust package
2. Create a symlink farm in a passthru attribute that combines the two packages
3. Reference via that passthru attribute so that Hydra does not eval it. 

The base package set is not made for being used in this way unfortunately, as nixpkgs is fundamentally single-target.
