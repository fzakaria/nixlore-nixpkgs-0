From: "andoriyu" <andoriyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openblas: build is taking too long on x64_86-linux
Date: Fri, 03 Jul 2026 20:14:23 +0000
Message-ID: <535863.c4879121823@nixpkgs.nixlore.dev>
In-Reply-To: <535863@nixpkgs.nixlore.dev>
References: <535863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535863#issuecomment-4879121823
X-GitHub-Login: andoriyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m also hitting what looks like the same hang.

For me it gets stuck in zblat3, specifically in the complex level-3 TRSM test. The process stays at 100% CPU on one core and produces no output for hours. Bouncing between cores from time to time.

Backtrace shows the OpenMP worker threads parked in gomp_barrier_wait_end -> gomp_barrier_wait, while the main thread is inside ztrsm_kernel_RT_BARCELONA in libopenblas.so.

So the hang appears to be in the ZTRSM kernel path itself, rather than the test harness. In my case there was no progress after about 14.5 hours.
