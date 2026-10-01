From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: split dev output
Date: Thu, 01 Oct 2026 12:23:58 +0000
Message-ID: <568869.c5931373327@nixpkgs.nixlore.dev>
In-Reply-To: <568869@nixpkgs.nixlore.dev>
References: <568869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568869#issuecomment-5931373327
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review run. The rtabmap failure is on master already and has nothing to do with this PR: g2o-20241228 doesn't compile against fmt 12 (`sparse_optimizer.cpp:510`, a format string with more `{}` than arguments), so rtabmap isn't building on Hydra either. It's fixed upstream in RainerKuemmerle/g2o@18b1894778a7, but there's no release with it yet, so #569004 backports it as a `fetchpatch`.

With #569004, rtabmap builds against this PR, and `rtabmap-console --version` runs (PCL 1.15.1 / VTK 9.5.2) with nothing missing from ldd. Its installed CMake targets still keep `pcl-dev` in its runtime closure; that's not a regression, since before this PR they pinned all of pcl. #569009 splits rtabmap's own outputs too. I also built all four together (this, #568868, #569004, #569009):

| rtabmap runtime closure | size | `-dev` paths |
|---|---|---|
| master + #569004 | 4102 MiB | 93 |
| + this PR | 4102 MiB | 94 |
| + #568868 + #569009 | 3840 MiB | 15 |

Those runs are x86_64-linux; aarch64-linux builds are running and I'll update the descriptions when they finish.
