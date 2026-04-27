From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: build rusty-v8 on big-parallel
Date: Mon, 27 Apr 2026 20:33:32 +0000
Message-ID: <514057.c4330261528@nixpkgs.nixlore.dev>
In-Reply-To: <514057@nixpkgs.nixlore.dev>
References: <514057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514057#issuecomment-4330261528
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point, and I finally figured it out again.

deno worked fine before, and it will work fine again. The bottleneck of that build is one crate, which makes that single-threaded.

rusty-v8 is mostly busy compiling c/c++ code. That is highly parallelizable. On a older 32-core Intel CPU it takes less than 30 minutes in total. On the default Hydra builder, it is dual-core, leading to easily multi-hour builds, and without any log output.
The solution is to build this on big-parallel.
