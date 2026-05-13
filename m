From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitterentropy: 3.6.3 -> 3.7.0; jitterentropy-rngd: 1.2.8 -> 1.3.1
Date: Wed, 13 May 2026 03:41:56 +0000
Message-ID: <516780.c4436972817@nixpkgs.nixlore.dev>
In-Reply-To: <516780@nixpkgs.nixlore.dev>
References: <516780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516780#issuecomment-4436972817
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be aware this introduced a bug in the upstream systemd service https://github.com/smuellerDD/jitterentropy-rngd/issues/33 that makes `jitterentropy-rngd` get killed with SIGSYS by systemd's seccomp filter

An intended fix was commited https://github.com/smuellerDD/jitterentropy-rngd/commit/1fcb73455b67b5603708d991daf52c1c5b29865e, but it does not fully resolve the issue.

I opened an upstream PR with the fix: https://github.com/smuellerDD/jitterentropy-rngd/pull/34

---

I made a PR to fix/track it  https://github.com/NixOS/nixpkgs/pull/519637
