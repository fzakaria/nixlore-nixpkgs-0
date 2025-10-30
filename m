From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression: infinite recursion when passing a function to nixpkgs' config arg
Date: Thu, 30 Oct 2025 15:16:23 +0000
Message-ID: <456994.c3468547349@nixpkgs.nixlore.dev>
In-Reply-To: <456994@nixpkgs.nixlore.dev>
References: <456994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456994#issuecomment-3468547349
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I had fixed this...

From what I remember, setting the type to `types.raw` instead of `types.listOf (types.attrsOf types.anything)` allowed evaluation to succeed, as did removing the options entirely.

I'll make a PR to change the type back to `types.raw` in the interim (which is what it would be without an option; see the `freeformType` attribute in `pkgs/top-level/config.nix`.

CC @infinisil -- any idea why this would cause infinite recursion? Presence or absence of packages at the top level of the package set shouldn't be conditioned on something like license, right?
