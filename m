From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: 0.8.0 -> 0.8.2
Date: Mon, 06 Jul 2026 15:17:13 +0000
Message-ID: <538435.c4894457429@nixpkgs.nixlore.dev>
In-Reply-To: <538435@nixpkgs.nixlore.dev>
References: <538435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538435#issuecomment-4894457429
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce the darwin test failure, with or without sandbox=relaxed. Hydra doesn't use the sandbox (so why does gha review?), but I added those tests to the skip list anyway.

Patched for aarch64-linux to fix the build. 

The aarch64-linux build takes over 16GB of memory. It may be approaching the point where it won't fit in the default hydra build slot, so if hydra times out building we'll need to target a larger builder. :/

All three platforms are now building for me.
