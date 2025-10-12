From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2509.1 -> 2510
Date: Sun, 12 Oct 2025 19:06:07 +0000
Message-ID: <450537.c3395233889@nixpkgs.nixlore.dev>
In-Reply-To: <450537@nixpkgs.nixlore.dev>
References: <450537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450537#issuecomment-3395233889
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out I based the PR off of a branch that didn't have the LLVM version bump in master. Fixed by rebasing on master and specifically pinning to llvmPackages_20.

Have you tested llvmPackages_21 as well? AFAICS the API change was made in https://github.com/llvm/llvm-project/commit/30633f30894129919050f24fdd1f8f6bc46beae0 , which hasn't landed in any official release yet.

Granted, in practice FEX won't care that deeply about the specific LLVM version used either way, so LLVM 20 is fine to use as well.

EDIT, turns out another API change did make it into LLVM 21: https://github.com/llvm/llvm-project/commit/13e1a2cb2246dc5e9a4afcdacabed4d43154ec3f
