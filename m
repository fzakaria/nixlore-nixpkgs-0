From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Thu, 20 Aug 2026 00:39:39 +0000
Message-ID: <552872.c5349745194@nixpkgs.nixlore.dev>
In-Reply-To: <552872@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#issuecomment-5349745194
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, seems like the error originates from the fact that while `useLLVM` is evals to `true`, `llvm-config` from `pkgs` and `pkgsLLVM` are not the same, causing the ABI mismatched in the build error.

I also dont think `canExecute` would work here either.

Maybe we can use `lib.systems.equals` but seems like it has perf issue (#421579).
