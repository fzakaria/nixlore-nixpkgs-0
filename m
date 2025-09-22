From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.xmobar: fix for znver3
Date: Mon, 22 Sep 2025 17:10:36 +0000
Message-ID: <445229.c3320252458@nixpkgs.nixlore.dev>
In-Reply-To: <445229@nixpkgs.nixlore.dev>
References: <445229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445229#issuecomment-3320252458
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely missed that issue--thank you for the reference (and reply)! I'll close this PR since this workaround isn't a solution.

> If you can confirm that this issue will happen with the LLVM backend in general, I'm happy to extend the workaround to any GHC with useLLVM.

I'm unable to reproduce the cyclic dependency error with only `useLLVM`. It looks like the combination of the LLVM backend and the additional compile flags I added to the builder ("-optc=-march=znver3", "-optlo=-mcpu=znver3", "-O2") trigger the DCE issue you linked.
