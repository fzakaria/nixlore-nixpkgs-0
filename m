From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 04 Sep 2025 19:18:29 +0000
Message-ID: <439258.c3255250880@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3255250880
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we are currently trying our best to remove as many older GHC versions as possible since keeping them around increases the maintenance burden not just for the Haskell subsystem, but also LLVM since some backends use pretty old versions. Currently, we are looking at removing everything < 9.4.

This change could possibly work as we could add the old GHCs purely for bootstrapping with the NCG backend of GHC for powerpc. However, I am _shivering_ at the amount of code and patches added in this PR and not necessarily looking forward to keeping this working.

I think the most promising solution for increasing is using the fact that we can cross compile GHC 9.4 completely. The idea would be to create “haskell bootstrap tools” archives from that for other platforms. This would also solve the issue for riscv64-linux etc. However, this is an unproven theory at the moment.
