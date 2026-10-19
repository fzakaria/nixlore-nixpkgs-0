From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update umpire, SIRIUS and LibVdwXC
Date: Mon, 19 Oct 2026 15:22:28 +0000
Message-ID: <574846.c6270785329@nixpkgs.nixlore.dev>
In-Reply-To: <574846@nixpkgs.nixlore.dev>
References: <574846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574846#issuecomment-6270785329
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's split off the CUDA issues into seperate PR:
`umpire` fails to build with CUDA enabled:
```
/build/source/tests/integration/resource_aware_pool_tests.cpp:366:169: error: expected primary-expression before 'class'
  366 |   EXPECT_EQ(res, camp::resources::Resource{Host{}});
```
(nix-build -A umpire --arg config '{cudaSupport=true;}')
