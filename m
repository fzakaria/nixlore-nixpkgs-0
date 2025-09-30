From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Tue, 30 Sep 2025 11:41:33 +0000
Message-ID: <446976.c3351597366@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#issuecomment-3351597366
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do the diffing at all, why not simply evaluate the entire `release.nix` with `rocmSupport = true`? Derivations that are affected by ROCm will be rebuilt, derivations that aren't will map into the exact same (memoized) vanilla jobs. The builders and the cache are shared and global. One day perhaps we'll have a smart enough scheduler, the queue would be global as well?

We used to do eval-time diffing for CUDA, but only because we relied on an external Cachix and couldn't do meaningful deduplication at the stores and substitutors layers.
