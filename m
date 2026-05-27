From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Wed, 27 May 2026 16:54:48 +0000
Message-ID: <506793.c4556698400@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4556698400
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xokdvium fair point. Wall-time, merge-base (`8d92991`) vs tip (`a80e110`), hyperfine 1.20, Nix 2.34.6, `nix-instantiate --eval --strict --readonly-mode --option eval-cache false`:
> 
> **`hello.drvPath`** (n=100): median 378.3 → 375.9 ms (**-0.6%**), min 368.8 → 367.9 ms.
> 
> **`python3Packages.*` drvPath force** (10,216 derivations, n=10): mean 20.238 → 20.084 s (**-0.76%**), min 20.085 → 19.966 s.
> 
> So you're right — the wall-time delta is well below what `nrOpUpdates -8.96%` suggests. Skipped full top-level forcing (~3 min/run); extrapolating I'd expect ≤1% there too.

Do we want to merge this then? I’d defer to @xokdvium here tbh.
