From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy{_1}: remove blas dependencies on darwin
Date: Fri, 24 Oct 2025 06:45:04 +0000
Message-ID: <455045.c3441346469@nixpkgs.nixlore.dev>
In-Reply-To: <455045@nixpkgs.nixlore.dev>
References: <455045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455045#issuecomment-3441346469
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that target sdk is 14.4,

Could you expand a bit more info on this change? Also, since I'm pretty much the only maintainer of both numpy and scipy, could you join https://github.com/NixOS/nixpkgs/pull/455057 into this PR so it'd be easier to review them both at the same time?

I'm not a big expert in this subject, though I had a few contributions like this in the past. Are you familiar with [this part of the documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-overlays-alternatives-blas-lapack)? I wonder whether the blasProvider for Darwin should in general be `Accelerate`. I suspect that the changes here will break a little bit the ability to change the providers on Darwin in case someone will wish to not use `Accelerate` on their Darwin platform.
