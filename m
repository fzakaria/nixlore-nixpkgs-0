From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: skip flakey test
Date: Mon, 20 Jul 2026 23:30:33 +0000
Message-ID: <542047.c5028292318@nixpkgs.nixlore.dev>
In-Reply-To: <542047@nixpkgs.nixlore.dev>
References: <542047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542047#issuecomment-5028292318
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah this is a big build, that's probably pushing the limits of your system. I've actually started monitoring it a bit more closely because if it gets much bigger we may have issues in hydra on the default sizing. Out of curiosity how long does it take you to build this? :)

As I said in my previous comment, it takes 3 hours and 10 minutes for me on Aarch64. It takes only 40 minutes on x86_64 (AMD 7940HS, 16 cores @ 5.26 GHz, 64 GiB RAM).

Given that (for now) it still reliably builds for me without `topology::test::reload::topology_reload_reuses_removed_enrichment_table_source_key`, can we skip that with the same logic we used for skipping `topology::test::reload::topology_reload_preserves_enrichment_table_state`? I can send you a PR if you would like.

Incidentally, I did briefly look into why the build is so slow - I think it's because the vast majority of Vector fits into a single package, which cargo builds single-threaded. If the sinks and sources were all broken into their own packages, that would allow more parallelism in the build steps and hopefully reduce the size of each object file. Here are graphs of the CPU and memory usage during a build on Aarch64:

https://github.com/user-attachments/assets/8e29cc2f-5253-4955-823e-8884ae04a7e5
https://github.com/user-attachments/assets/032d22ac-3635-4b19-bbc9-e21bc5ae4c8a

As you can see, about half the build time is spent single-threaded, and the massive swap usage only really happens during the very end of the build phase (final linking?) and the test phase (Maybe test parallelism needs to be turned down?).
