From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: fix building without OpenCL and hardware rendering support
Date: Sat, 20 Sep 2025 21:38:57 +0000
Message-ID: <444749.r3249290430@nixpkgs.nixlore.dev>
In-Reply-To: <444749@nixpkgs.nixlore.dev>
References: <444749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444749#pullrequestreview-3249290430
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you up for testing this on `staging` (or waiting until the upcoming `staging-next` merges)? We’re updating the default LLVM to 21, which includes the fix PR you linked on Matrix. It’s possible that the Clang and OpenCL build will just work at that point and we can skip the conditional.

`withVa` seems okay, but does it make sense to vary it independently of `galliumDrivers` or should we just define it in a `let` like `withDozen`?
