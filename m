From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Tue, 20 Oct 2026 17:13:22 +0000
Message-ID: <575988.c6296693016@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6296693016
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `unstick` solution sounds reasonable to me.

My first thought with the rosetta/ffreep issue is to use something like [x87sidecar](https://github.com/athei/x87sidecar/tree/master) to fix things on rosetta's side, but it doesn't look like it supports that specific instruction either.

One of my use cases with quartus has been to run synthesis inside of stdenv (with `fusesoc`) as part of some basic CI checks, so having to override the package inside our flake if I happen to be running apple silicon seems like it'd be a huge pain.

I'll defer to the other maintainers since I'm pretty new, but I'm leaning towards at the very least exposing a `withRosettaWorkaround` override or something along those lines.
