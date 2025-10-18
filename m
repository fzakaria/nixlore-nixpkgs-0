From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: try to fix race
Date: Sat, 18 Oct 2025 17:19:39 +0000
Message-ID: <453191.c3418675216@nixpkgs.nixlore.dev>
In-Reply-To: <453191@nixpkgs.nixlore.dev>
References: <453191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453191#issuecomment-3418675216
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to observe the same error once locally for `ci/parse` in #453214. This calls multiple `nix-instantiate`, too.

I also observe the sqlite error regularly when using [nix-eval-jobs](https://github.com/nix-community/nix-eval-jobs) and/or [nix-fast-build](https://github.com/Mic92/nix-fast-build). These tools are also based on spawning multiple evals concurrently.

You'll see the error on almost all buildbot-nix eval logs (which uses nix-eval-jobs), e.g. https://buildbot.nix-community.org/#/builders/26/builds/7182/steps/2/logs/stdio
