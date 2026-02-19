From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add warning for `x86_64-darwin` deprecation
Date: Thu, 19 Feb 2026 14:20:31 +0000
Message-ID: <492100.c3927600168@nixpkgs.nixlore.dev>
In-Reply-To: <492100@nixpkgs.nixlore.dev>
References: <492100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492100#issuecomment-3927600168
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I already adjusted `ci/eval/outpaths.nix` (and the release checks). 

My bad

> Hydra already gets [tons of warnings](https://hydra.nixos.org/jobset/nixpkgs/unstable#tabs-errors) every eval and is fine, so I backed out changes to `release.nix` that I had locally, and it doesn’t look like the `packages-config.nix` consumers should be broken by a warning. 

Ahh, yeah the CI jobs that made use of those where for `x86_64-linux` only

> But unfortunately there are things in Nixpkgs that like to re‐import Nixpkgs, so I expect to have to do a little digging before CI passes, yeah.

We should really reduce the amount we re-import `nixpkgs`
