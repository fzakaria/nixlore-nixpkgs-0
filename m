From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix a lot of failures with Darwin sandbox
Date: Fri, 08 May 2026 16:51:27 +0000
Message-ID: <513476.c4408182576@nixpkgs.nixlore.dev>
In-Reply-To: <513476@nixpkgs.nixlore.dev>
References: <513476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513476#issuecomment-4408182576
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested on haskell-updates: Building warp on darwin with sandbox fails for me. When I do doCheck = false on it, it passes.

That's my expectation. I remember that being the case for months. But now that I wanted to disable the offending tests I can no longer reproduce it. I have sandbox enabled on nix-darwin, I've tried `--option sandbox true`. It somehow passes all tests.
```bash
$ uname -a
Darwin MacBookPro.Home 25.3.0 Darwin Kernel Version 25.3.0: Wed Jan 28 20:54:46 PST 2026; root:xnu-12377.91.3~2/RELEASE_ARM64_T6000 arm64

$ git rev-parse HEAD
ddbc8316a7013aadf0e286ae12cbac9425259337

$ nix-build -A haskellPackages.warp --check --option sandbox true
/nix/store/0f3374my2f8xa7sdhfgkzb3q20vmis3c-warp-3.4.9
```
