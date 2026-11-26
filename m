From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Thu, 26 Nov 2026 01:52:31 +0000
Message-ID: <540082.c7180229973@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7180229973
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/e7b768c8a0d5f49fe01942fa4b0677aabc52564d..f8bff8e142256b92dc6d8c56ebd5c38d45ea4474
- update `python3Packages.ccxt` from `4.5.64` to `4.5.92`
- since `4.5.65` https://github.com/ccxt/ccxt/pull/29093 they pinned all their direct and some transitive dependencies without using [PEP751 `pylock.toml`](https://peps.python.org/pep-0751/) or any other "modern" python package manager to pin all transitive dependcies.
  I've added a `deps.nix` to manually provide any dependency whose required version doesn't exists (higher or older) in the current nixpkgs, and pass them for transitive dependencies.
  I've tried locally `python3Packages.overrideScope` like home-assistant: https://github.com/NixOS/nixpkgs/blob/850558c732cabc8b5bf3cc6db65e491da06e181f/pkgs/servers/home-assistant/default.nix#L125-L127 but no luck.
  I know this would break when any its dependency got updated in nixpkgs due to mismatched version, but I can't tell its minimum required version for each dependency.
- update `meta.description` with its repo description
- change `meta.homepage` to their apex domain
- add `meta.changelog`
