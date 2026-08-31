From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.proxychains: fix assertion logic
Date: Mon, 31 Aug 2026 17:20:15 +0000
Message-ID: <558448.c5481904104@nixpkgs.nixlore.dev>
In-Reply-To: <558448@nixpkgs.nixlore.dev>
References: <558448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558448#issuecomment-5481904104
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks for the review — and for reading the module rather than just the diff.

On the non-blocking question: `random` + `length = null` is intentional, and
it is a real, distinct configuration. In proxychains-ng, `chain_len` is the
only thing that sets `proxychains_max_chain`, which defaults to 1
([libproxychains.c](https://github.com/rofl0r/proxychains-ng/blob/master/src/libproxychains.c),
`unsigned int proxychains_max_chain = 1;` and the `chain_len` branch in
`get_chain_data`). The `RANDOM_TYPE` case in `connect_proxy_chain` then
builds a chain of `max_chain` proxies — so without `chain_len`, random mode
picks a single random proxy per connection, and with `chain_len = 5` it picks
a random chain of five. That matches the option description: "Each connection
will be done via random proxy (or proxy chain, see `chain.length`)".

The module already generates that case correctly: the `chain_len` line is
only emitted when `type == "random"`, and the parser treats a missing value
(`toString null` = `""`) as 0, which it maps to 1. So `random` + `null`
passes the assertion and produces a valid `random_chain` config with no
`chain_len` line — exactly the default-proxychains behavior. The two
options are independent on purpose.

Disclosure: this reply was drafted with LLM assistance (Claude, via Claude
Code). I checked the proxychains-ng parser and the module's config file
generation myself; the reasoning above is mine.
