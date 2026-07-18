From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Sat, 18 Jul 2026 23:31:16 +0000
Message-ID: <506184.c5013348119@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-5013348119
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered using `mixFodDeps` instead? I wonder if this would make your life easier, at the cost of rebuild efficiency.

Ah, yes, it would, `mixFodDeps` is what was used by previous attempts to package Bonfire:
https://github.com/bonfire-networks/bonfire-app/blob/03c6cc1ddbec1dfe99a7967c9444cb7bdb040b73/nix/package.nix#L16-L33

But I've been struggling/able to avoid it up to now, because it undermines the added value of using `nix` wrt. Docker
to precisely blame reproducibility problems and build from source instead of pulling dozens of `binaryNativeCode`
(C and Rust NIFs, `xla`, `opencv`, …),
sometimes not even [free software without upstream developers being aware](https://github.com/bonfire-networks/bonfire-app/issues/1637).
