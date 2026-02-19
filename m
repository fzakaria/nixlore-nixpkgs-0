From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix UB causing SIGTRAP on aarch64-darwin MPS
Date: Thu, 19 Feb 2026 01:54:43 +0000
Message-ID: <489817.c3924224281@nixpkgs.nixlore.dev>
In-Reply-To: <489817@nixpkgs.nixlore.dev>
References: <489817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489817#issuecomment-3924224281
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc. @GaetanLepage 
Since `Shape.mm` (MPS cat op) was refactored out in pytorch/pytorch#166556, `CPUBlas.cpp` patch is only needed. 
It is sitll unfixed in both upstream main and v2.10.0. I'm preparing an upstream PR for that one.

Both patches are needed for the current v2.9.1 in nixpkgs. when we eventually bum to 2.10.x, the `Shape.mm` patch can be dropped but CPUBlas.cpp must stay until upstream merges the fix.

On that note, the 2.10.0 bump in #484881 has been stucked. any idea if that's getting resolved soon, or is there a workaround in progress?

In the meantime, should we go ahead and merge this as-is for v2.9.1? the `Shape.mm` fix adresses a real crash (SIGTRAP on torch.cat via MPS) on aarch64-darwin, so there's practical value in landing it now rather than waiting.
