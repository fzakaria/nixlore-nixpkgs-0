From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: skip flakey test
Date: Mon, 20 Jul 2026 04:41:43 +0000
Message-ID: <542047.c5018856825@nixpkgs.nixlore.dev>
In-Reply-To: <542047@nixpkgs.nixlore.dev>
References: <542047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542047#issuecomment-5018856825
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it built fine in hydra, but yes some of these are timing tests. In general I'd expect timing tests to be more likely to fail on hydra, given the compute contention. e.g. this build took 3 hours. https://hydra.nixos.org/build/337981621

I do my Arm builds on an RK3588 (8 cores @ 2.4 GHz, 16 GiB RAM). With `topology::test::reload::topology_reload_reuses_removed_enrichment_table_source_key` skipped in addition to the existing skipped tests, building the derivation on an otherwise idle machine takes 3 hours and 10 minutes. `topology::test::reload::topology_reload_reuses_removed_enrichment_table_source_key` failed for me on 2 out of 2 attempts before I added an overlay to skip it.

I wonder if it's actually RAM contention more than CPU contention - the build peaked at 21 GiB of swap used along with 14 GiB of RAM.

> Are you not using the cache and that's why you're building vector?

I build Vector with a [local patch](https://github.com/quentinmit/isz/blob/main/nix/pkgs/vector/loki-raw-labels.patch) in the Loki sink, so I can't benefit from the cached builds.
